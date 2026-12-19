<?php
require dirname(__DIR__,3).'/vendor/autoload.php';
$root=dirname(__DIR__,3);$app=require $root.'/bootstrap/app.php';$app->make(Illuminate\Contracts\Console\Kernel::class)->bootstrap();
use Illuminate\Support\Facades\{DB,Schema,Artisan};
$maintenance=false;$failed=false;
try {
 if(DB::connection()->getDatabaseName()!=='sipuri'||DB::connection()->getDriverName()!=='mariadb')throw new RuntimeException('Unexpected connection');
 if(Schema::hasTable('credential_events')||Schema::hasColumn('users','credentials_version'))throw new RuntimeException('Schema already exists; do not overwrite');
 if(!$app->isDownForMaintenance()){Artisan::call('down',['--retry'=>10]);$maintenance=true;}
 $stamp=(new DateTimeImmutable('now',new DateTimeZone('Asia/Jakarta')))->format('Ymd-His');$backup=$root.'/storage/app/private/database-backups/credentials-'.$stamp;mkdir($backup,0700,true);copy($root.'/.env',$backup.'/.env.backup');
 $pdo=DB::connection()->getPdo();$tables=$pdo->query('SHOW TABLES')->fetchAll(PDO::FETCH_COLUMN);$baseline=[];
 $file=fopen($backup.'/sipuri.sql','xb');if(!$file)throw new RuntimeException('Cannot create backup');
 fwrite($file,"-- Restore ONLY into a NEW EMPTY database. No DROP statements.\nSET NAMES utf8mb4;\nSET FOREIGN_KEY_CHECKS=0;\n");
 $normalize=function($rows){$data=array_map(fn($r)=>json_encode($r,JSON_THROW_ON_ERROR),$rows);sort($data,SORT_STRING);return $data;};
 $pdo->beginTransaction();
 foreach($tables as $table){
  $name='`'.str_replace('`','``',$table).'`';$rows=$pdo->query('SELECT * FROM '.$name)->fetchAll(PDO::FETCH_ASSOC);$baseline[$table]=['count'=>count($rows),'hash'=>hash('sha256',implode("\n",$normalize($rows)))];
  fwrite($file,$pdo->query('SHOW CREATE TABLE '.$name)->fetch(PDO::FETCH_NUM)[1].";\n");
  foreach($rows as $row){$cols=array_map(fn($k)=>'`'.str_replace('`','``',$k).'`',array_keys($row));$values=array_map(fn($v)=>$v===null?'NULL':$pdo->quote((string)$v),array_values($row));fwrite($file,'INSERT INTO '.$name.' ('.implode(',',$cols).') VALUES ('.implode(',',$values).");\n");}
 }
 $pdo->commit();fwrite($file,"SET FOREIGN_KEY_CHECKS=1;\n");fclose($file);file_put_contents($backup.'/verification.json',json_encode($baseline,JSON_PRETTY_PRINT|JSON_THROW_ON_ERROR));echo 'Backup: '.$backup.PHP_EOL;
 $exit=Artisan::call('migrate',['--path'=>'database/migrations/2026_10_30_000006_add_credential_security.php','--force'=>true]);if($exit!==0)throw new RuntimeException('Migration failed');
 foreach($baseline as $table=>$before){if($table==='migrations')continue;$rows=$pdo->query('SELECT * FROM `'.str_replace('`','``',$table).'`')->fetchAll(PDO::FETCH_ASSOC);
  if($table==='users'){foreach($rows as &$row){if((int)$row['credentials_version']!==0)throw new RuntimeException('Unexpected credential change');unset($row['credentials_version']);}unset($row);}
  if(count($rows)!==$before['count']||hash('sha256',implode("\n",$normalize($rows)))!==$before['hash'])throw new RuntimeException('Unexpected source data change');echo 'Preserved '.$table.': '.$before['count']." rows, original values unchanged.\n";
 }
 $engine=$pdo->query("SELECT ENGINE FROM information_schema.TABLES WHERE TABLE_SCHEMA='sipuri' AND TABLE_NAME='credential_events'")->fetchColumn();
 if($engine!=='InnoDB'||DB::table('credential_events')->count()!==0)throw new RuntimeException('Audit table verification failed');
 echo "Credential audit: InnoDB, empty. All real passwords and account states unchanged.\n";
 file_put_contents($backup.'/migration-result.txt',"Credential migration complete. New users.credentials_version default 0 and empty InnoDB credential_events. Every original field value preserved. No real account password changed, no sessions revoked for testing.\n");file_put_contents(__DIR__.'/credentials-backup-location.txt',$backup);
}catch(Throwable $e){if(isset($pdo)&&$pdo->inTransaction())$pdo->rollBack();echo 'STOP: '.get_class($e).' code '.$e->getCode().'. No account reset, deletion or overwrite performed.'.PHP_EOL;$failed=true;}
finally {if($maintenance)Artisan::call('up');}
exit($failed?1:0);

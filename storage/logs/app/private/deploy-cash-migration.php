<?php
require dirname(__DIR__,3).'/vendor/autoload.php';
$root=dirname(__DIR__,3);$app=require $root.'/bootstrap/app.php';$app->make(Illuminate\Contracts\Console\Kernel::class)->bootstrap();
use Illuminate\Support\Facades\{DB,Schema,Artisan};
$maintenance=false;$failed=false;
try {
 if(DB::connection()->getDatabaseName()!=='sipuri'||DB::connection()->getDriverName()!=='mariadb')throw new RuntimeException('Unexpected connection');
 if(Schema::hasTable('cash_books')||Schema::hasTable('cash_transactions')||Schema::hasTable('cash_proofs')||Schema::hasTable('financial_reports'))throw new RuntimeException('Schema already exists; do not overwrite');
 if(!$app->isDownForMaintenance()){Artisan::call('down',['--retry'=>10]);$maintenance=true;}
 $stamp=(new DateTimeImmutable('now',new DateTimeZone('Asia/Jakarta')))->format('Ymd-His');$backup=$root.'/storage/app/private/database-backups/cash-'.$stamp;mkdir($backup,0700,true);copy($root.'/.env',$backup.'/.env.backup');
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
 $exit=Artisan::call('migrate',['--path'=>'database/migrations/2026_11_08_000007_create_cash_book_and_reports.php','--force'=>true]);if($exit!==0)throw new RuntimeException('Migration failed');
 foreach($baseline as $table=>$before){if($table==='migrations')continue;$rows=$pdo->query('SELECT * FROM `'.str_replace('`','``',$table).'`')->fetchAll(PDO::FETCH_ASSOC);
  if(count($rows)!==$before['count']||hash('sha256',implode("\n",$normalize($rows)))!==$before['hash'])throw new RuntimeException('Unexpected source data change');echo 'Preserved '.$table.': '.$before['count']." rows, original values unchanged.\n";
 }
 foreach(['cash_books','cash_transactions','cash_proofs','financial_reports'] as $table){
  $engine=DB::table('information_schema.TABLES')->where('TABLE_SCHEMA','sipuri')->where('TABLE_NAME',$table)->value('ENGINE');
  if($engine!=='InnoDB')throw new RuntimeException('New table engine verification failed');
  $count=DB::table($table)->count();if($count!==($table==='cash_books'?1:0))throw new RuntimeException('Unexpected new data');
  echo 'Verified '.$table.': InnoDB, '.$count.' rows.'.PHP_EOL;
 }
 $book=DB::table('cash_books')->where('id',1)->first();if($book->starts_on!==null||$book->opening_balance!==null)throw new RuntimeException('Opening balance must remain unconfigured');
 file_put_contents($backup.'/migration-result.txt',"Cash migration complete. All original tables/field values preserved. New cash_books unconfigured; cash_transactions/cash_proofs/financial_reports empty, all InnoDB. No example transactions or amounts inserted.\n");
 file_put_contents(__DIR__.'/cash-backup-location.txt',$backup);
 echo "Opening balance remains unconfigured. No payments, account states, or existing financial data changed.\n";
}catch(Throwable $e){if(isset($pdo)&&$pdo->inTransaction())$pdo->rollBack();echo 'STOP: '.get_class($e).' code '.$e->getCode().'. No source data reset, deletion or overwrite performed.'.PHP_EOL;$failed=true;}
finally {if($maintenance)Artisan::call('up');}
exit($failed?1:0);

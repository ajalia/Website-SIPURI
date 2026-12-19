<?php
require dirname(__DIR__,3).'/vendor/autoload.php';
$root=dirname(__DIR__,3);
$app=require $root.'/bootstrap/app.php';
$app->make(Illuminate\Contracts\Console\Kernel::class)->bootstrap();
use Illuminate\Support\Facades\{DB,Schema,Artisan};
$maintenance=false;
try {
    if(DB::connection()->getDatabaseName()!=='sipuri' || DB::connection()->getDriverName()!=='mariadb') throw new RuntimeException('Unexpected connection');
    if(Schema::hasTable('house_residencies') || Schema::hasTable('residency_changes')) throw new RuntimeException('Destination tables already exist; no overwrite');
    if(DB::table('houses')->join('users','users.id','=','houses.current_user_id')->where(fn($q)=>$q->where('users.role','!=','warga')->orWhere('users.registration_status','!=','approved')->orWhereColumn('users.rt_id','!=','houses.rt_id'))->exists()) throw new RuntimeException('Existing occupancy requires review');
    if(!$app->isDownForMaintenance()) { Artisan::call('down',['--retry'=>10]); $maintenance=true; }
    $stamp=(new DateTimeImmutable('now',new DateTimeZone('Asia/Jakarta')))->format('Ymd-His');
    $backup=$root.'/storage/app/private/database-backups/rt-'.$stamp;
    mkdir($backup,0700,true);
    copy($root.'/.env',$backup.'/.env.backup');
    copy($root.'/config/database.php',$backup.'/database-config.php.backup');
    $pdo=DB::connection()->getPdo();
    $tables=$pdo->query('SHOW TABLES')->fetchAll(PDO::FETCH_COLUMN);
    $signature=function($table)use($pdo){
        $rows=$pdo->query('SELECT * FROM `'.str_replace('`','``',$table).'`')->fetchAll(PDO::FETCH_ASSOC);
        $encoded=array_map(fn($row)=>json_encode($row,JSON_THROW_ON_ERROR),$rows);
        sort($encoded,SORT_STRING);
        return ['count'=>count($rows),'hash'=>hash('sha256',implode("\n",$encoded))];
    };
    $baseline=[];
    $file=fopen($backup.'/sipuri.sql','xb');
    if(!$file)throw new RuntimeException('Backup cannot be created');
    fwrite($file,"-- Restore only into a NEW EMPTY database. No DROP statements.\nSET NAMES utf8mb4;\nSET FOREIGN_KEY_CHECKS=0;\n");
    $pdo->beginTransaction();
    foreach($tables as $table){
        $name='`'.str_replace('`','``',$table).'`';
        $ddl=$pdo->query('SHOW CREATE TABLE '.$name)->fetch(PDO::FETCH_NUM)[1];
        fwrite($file,$ddl.";\n");
        foreach($pdo->query('SELECT * FROM '.$name)->fetchAll(PDO::FETCH_ASSOC) as $row){
            $cols=array_map(fn($k)=>'`'.str_replace('`','``',$k).'`',array_keys($row));
            $values=array_map(fn($v)=>$v===null?'NULL':$pdo->quote((string)$v),array_values($row));
            fwrite($file,'INSERT INTO '.$name.' ('.implode(',',$cols).') VALUES ('.implode(',',$values).");\n");
        }
        $baseline[$table]=$signature($table);
    }
    $pdo->commit();
    fwrite($file,"SET FOREIGN_KEY_CHECKS=1;\n");fclose($file);
    file_put_contents($backup.'/verification.json',json_encode($baseline,JSON_PRETTY_PRINT|JSON_THROW_ON_ERROR));
    echo 'Backup: '.$backup.PHP_EOL;
    $exit=Artisan::call('migrate',['--path'=>'database/migrations/2026_10_29_000003_create_house_residencies.php','--force'=>true]);
    if($exit!==0)throw new RuntimeException('Migration failed');
    foreach($baseline as $table=>$before){
        if($table==='migrations')continue;
        if($signature($table)!==$before)throw new RuntimeException('Existing data changed: '.$table);
        echo 'Preserved '.$table.': '.$before['count']." rows, all values unchanged.\n";
    }
    $current=DB::table('houses')->whereNotNull('current_user_id')->count();
    $residencies=DB::table('house_residencies')->count();
    if($current!==$residencies)throw new RuntimeException('Backfill count mismatch');
    $engines=$pdo->query("SELECT TABLE_NAME,ENGINE FROM information_schema.TABLES WHERE TABLE_SCHEMA='sipuri' AND TABLE_NAME IN ('house_residencies','residency_changes')")->fetchAll(PDO::FETCH_ASSOC);
    foreach($engines as $table){if($table['ENGINE']!=='InnoDB')throw new RuntimeException('Unexpected engine');echo $table['TABLE_NAME'].': InnoDB'.PHP_EOL;}
    echo 'Backfilled current residencies: '.$residencies.PHP_EOL;
    file_put_contents($backup.'/migration-result.txt',"RT migration completed. All pre-existing table values unchanged except migration history.\nBackfilled residencies: $residencies\nNew tables: house_residencies, residency_changes (InnoDB).\n");
    file_put_contents(__DIR__.'/rt-backup-location.txt',$backup);
} catch(Throwable $e){
    if(isset($pdo)&&$pdo->inTransaction())$pdo->rollBack();
    echo 'STOP: '.get_class($e).' code '.$e->getCode().'. No database reset or deletion performed. Configuration unchanged.'.PHP_EOL;
    exit(1);
} finally { if($maintenance)Artisan::call('up'); }

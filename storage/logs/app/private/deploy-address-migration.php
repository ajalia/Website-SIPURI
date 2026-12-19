<?php
require dirname(__DIR__,3).'/vendor/autoload.php';
$root=dirname(__DIR__,3);
$app=require $root.'/bootstrap/app.php';
$app->make(Illuminate\Contracts\Console\Kernel::class)->bootstrap();
use Illuminate\Support\Facades\{DB,Schema,Artisan};
use App\Support\AddressDataAudit;
$maintenance=false;
$failed=false;
try {
    if(DB::connection()->getDatabaseName()!=='sipuri'||DB::connection()->getDriverName()!=='mariadb')throw new RuntimeException('Unexpected connection');
    if(Schema::hasTable('address_write_locks'))throw new RuntimeException('Lock table already exists; do not overwrite');
    if(!$app->isDownForMaintenance()){Artisan::call('down',['--retry'=>10]);$maintenance=true;}
    $stamp=(new DateTimeImmutable('now',new DateTimeZone('Asia/Jakarta')))->format('Ymd-His');
    $backup=$root.'/storage/app/private/database-backups/address-'.$stamp;
    mkdir($backup,0700,true);
    copy($root.'/.env',$backup.'/.env.backup');
    $pdo=DB::connection()->getPdo();$tables=$pdo->query('SHOW TABLES')->fetchAll(PDO::FETCH_COLUMN);
    $baseline=[];$file=fopen($backup.'/sipuri.sql','xb');if(!$file)throw new RuntimeException('Backup cannot be created');
    fwrite($file,"-- Restore only into a NEW EMPTY database. No DROP statements.\nSET NAMES utf8mb4;\nSET FOREIGN_KEY_CHECKS=0;\n");
    $pdo->beginTransaction();
    foreach($tables as $table){
        $name='`'.str_replace('`','``',$table).'`';$rows=$pdo->query('SELECT * FROM '.$name)->fetchAll(PDO::FETCH_ASSOC);$baseline[$table]=$rows;
        fwrite($file,$pdo->query('SHOW CREATE TABLE '.$name)->fetch(PDO::FETCH_NUM)[1].";\n");
        foreach($rows as $row){
            $cols=array_map(fn($k)=>'`'.str_replace('`','``',$k).'`',array_keys($row));
            $values=array_map(fn($v)=>$v===null?'NULL':$pdo->quote((string)$v),array_values($row));
            fwrite($file,'INSERT INTO '.$name.' ('.implode(',',$cols).') VALUES ('.implode(',',$values).");\n");
        }
    }
    $pdo->commit();fwrite($file,"SET FOREIGN_KEY_CHECKS=1;\n");fclose($file);
    $plan=AddressDataAudit::inspect();
    file_put_contents($backup.'/address-audit-before.json',json_encode($plan,JSON_PRETTY_PRINT|JSON_THROW_ON_ERROR));
    echo 'Backup: '.$backup.PHP_EOL;
    $exit=Artisan::call('migrate',['--path'=>'database/migrations/2026_10_29_000004_normalize_addresses_and_add_write_lock.php','--force'=>true]);
    if($exit!==0)throw new RuntimeException('Migration failed');
    $normalize=function($rows){$encoded=array_map(fn($r)=>json_encode($r,JSON_THROW_ON_ERROR),$rows);sort($encoded,SORT_STRING);return $encoded;};
    foreach($baseline as $table=>$rows){
        if($table==='migrations')continue;
        foreach($plan['updates'] as $update)if($update['table']===$table){foreach($rows as &$row)if($row['id']==$update['id']){$row['block']=$update['block'];$row['house_number']=$update['house_number'];}unset($row);}
        $after=$pdo->query('SELECT * FROM `'.str_replace('`','``',$table).'`')->fetchAll(PDO::FETCH_ASSOC);
        if($normalize($rows)!==$normalize($after))throw new RuntimeException('Unexpected existing data change');
        echo 'Verified '.$table.': '.count($rows).' rows; no changes beyond approved normalization.'.PHP_EOL;
    }
    $engine=$pdo->query("SELECT ENGINE FROM information_schema.TABLES WHERE TABLE_SCHEMA='sipuri' AND TABLE_NAME='address_write_locks'")->fetchColumn();
    if($engine!=='InnoDB'||DB::table('address_write_locks')->where('id',1)->count()!==1)throw new RuntimeException('Lock table verification failed');
    $after=AddressDataAudit::inspect();
    file_put_contents($backup.'/address-audit-after.json',json_encode($after,JSON_PRETTY_PRINT|JSON_THROW_ON_ERROR));
    file_put_contents($backup.'/migration-result.txt',"Completed; address mutex InnoDB initialized.\nNormalized rows: ".count($plan['updates'])."\nIssues retained for manual review: ".count($after['issues'])."\nAccounts, houses, histories and credentials retained.\n");
    file_put_contents(__DIR__.'/address-backup-location.txt',$backup);
    echo 'Normalized rows: '.count($plan['updates']).PHP_EOL;
    echo 'InnoDB address mutex initialized. Legacy issues retained: '.count($after['issues']).PHP_EOL;
} catch(Throwable $e){
    if(isset($pdo)&&$pdo->inTransaction())$pdo->rollBack();
    echo 'STOP: '.get_class($e).' code '.$e->getCode().'. No reset, deletion or account merge performed.'.PHP_EOL;$failed=true;
} finally {if($maintenance)Artisan::call('up');}
exit($failed?1:0);

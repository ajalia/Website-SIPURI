<?php
require dirname(__DIR__,3).'/vendor/autoload.php';
$root=dirname(__DIR__,3);
$env=Dotenv\Dotenv::parse(file_get_contents($root.'/.env'));
$backup=__DIR__.'/database-backups/20261029-113142';
$source=new PDO('sqlite:'.$backup.'/database.sqlite',null,null,[PDO::ATTR_ERRMODE=>PDO::ERRMODE_EXCEPTION]);
$pdo=new PDO('mysql:host=127.0.0.1;port=3306;charset=utf8mb4',$env['DB_USERNAME']??'root',$env['DB_PASSWORD']??'',[PDO::ATTR_ERRMODE=>PDO::ERRMODE_EXCEPTION]);
$modified=false;
try {
 if($pdo->query("SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA='sipuri'")->fetchColumn()) throw new RuntimeException('Target has tables; stopped.');
 $pdo->exec('CREATE DATABASE IF NOT EXISTS sipuri CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci');
 $app=require $root.'/bootstrap/app.php';
 $app->make(Illuminate\Contracts\Console\Kernel::class)->bootstrap();
 $cfg=$app['config']->get('database.connections.mariadb');
 $cfg=array_merge($cfg,['url'=>null,'host'=>'127.0.0.1','port'=>3306,'database'=>'sipuri','username'=>$env['DB_USERNAME']??'root','password'=>$env['DB_PASSWORD']??'','engine'=>'InnoDB']);
 $app['config']->set('database.connections.destination',$cfg);
 $app['config']->set('database.default','destination');
 $exit=Illuminate\Support\Facades\Artisan::call('migrate',['--database'=>'destination','--force'=>true]);
 if($exit!==0) throw new RuntimeException('Migration failed.');
 echo "Migration completed.\n";
 $pdo->exec('USE sipuri');
 $tables=['rts','users','houses','registration_reviews','sessions','cache','cache_locks','jobs','job_batches','failed_jobs'];
 $pdo->beginTransaction();
 foreach($tables as $table){
  $rows=$source->query("SELECT * FROM `$table`")->fetchAll(PDO::FETCH_ASSOC);
  foreach($rows as $row){
   $cols=array_keys($row);
   $sql="INSERT INTO `$table` (`".implode('`,`',$cols).'`) VALUES ('.implode(',',array_fill(0,count($cols),'?')).')';
   $pdo->prepare($sql)->execute(array_values($row));
  }
 }
 $pdo->commit();
 foreach($tables as $table){
  $rows=$source->query("SELECT * FROM `$table` ORDER BY 1")->fetchAll(PDO::FETCH_ASSOC);
  $target=$pdo->query("SELECT * FROM `$table` ORDER BY 1")->fetchAll(PDO::FETCH_ASSOC);
  $normalize=fn($rs)=>array_map(fn($r)=>array_map(fn($v)=>$v===null?null:(string)$v,$r),$rs);
  if($normalize($rows)!==$normalize($target)) throw new RuntimeException('Verification mismatch: '.$table);
  echo 'Verified '.$table.': '.count($rows)." rows, all fields equal.\n";
 }
 foreach(['rts','users','houses','registration_reviews','jobs','failed_jobs'] as $table){
  $max=(int)$pdo->query("SELECT COALESCE(MAX(id),0) FROM `$table`")->fetchColumn();
  $seq=$source->prepare('SELECT seq FROM sqlite_sequence WHERE name=?');$seq->execute([$table]);
  $next=max($max,(int)$seq->fetchColumn())+1;
  $pdo->exec("ALTER TABLE `$table` AUTO_INCREMENT=$next");
  echo "Next ID $table: $next\n";
 }
 foreach($pdo->query("SELECT TABLE_NAME,ENGINE FROM information_schema.TABLES WHERE TABLE_SCHEMA='sipuri'")->fetchAll(PDO::FETCH_ASSOC) as $t){if($t['ENGINE']!=='InnoDB')throw new RuntimeException('Non InnoDB table.');}
 echo "All target tables InnoDB. Foreign keys remained enabled during import.\n";
 // Dedicated new test schema, never reuse an existing schema.
 $test='sipuri_test_'.date('Ymd_His');
 $pdo->exec("CREATE DATABASE `$test` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci");
 file_put_contents(__DIR__.'/test-database-name.txt',$test);
 $content=file_get_contents($root.'/.env');
 $values=['DB_CONNECTION'=>'mariadb','DB_HOST'=>'127.0.0.1','DB_PORT'=>'3306','DB_DATABASE'=>'sipuri','DB_URL'=>''];
 foreach($values as $k=>$v){$count=0;$content=preg_replace('/^'.preg_quote($k,'/').'=.*$/m',$k.'='.$v,$content,-1,$count);if(!$count)$content.="\n$k=$v\n";}
 if(!array_key_exists('DB_USERNAME',$env))$content.="\nDB_USERNAME=root\n";
 if(!array_key_exists('DB_PASSWORD',$env))$content.="\nDB_PASSWORD=\n";
 $modified=true;
 if(file_put_contents($root.'/.env',$content)===false)throw new RuntimeException('Cannot update local connection.');
 Illuminate\Support\Facades\Artisan::call('config:clear');
 echo "Local connection updated; config cache cleared. Test schema: $test\n";
} catch(Throwable $e){
 if($pdo->inTransaction())$pdo->rollBack();
 if($modified)copy($backup.'/.env.backup',$root.'/.env');
 echo 'STOP: '.get_class($e).' code '.$e->getCode().'. Local connection '.($modified?'restored':'unchanged').". No database deleted.\n";
 exit(1);
}

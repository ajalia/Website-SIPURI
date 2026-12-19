<?php
require dirname(__DIR__,3).'/vendor/autoload.php';
$app=require dirname(__DIR__,3).'/bootstrap/app.php';
$app->make(Illuminate\Contracts\Console\Kernel::class)->bootstrap();
try {
$c=Illuminate\Support\Facades\DB::connection();
echo 'Active driver: '.$c->getDriverName().'; database: '.$c->getDatabaseName().PHP_EOL;
$queries=[
 'users_rt'=>'SELECT COUNT(*) AS n FROM users u LEFT JOIN rts r ON r.id=u.rt_id WHERE u.rt_id IS NOT NULL AND r.id IS NULL',
 'houses_rt'=>'SELECT COUNT(*) AS n FROM houses h LEFT JOIN rts r ON r.id=h.rt_id WHERE r.id IS NULL',
 'houses_user'=>'SELECT COUNT(*) AS n FROM houses h LEFT JOIN users u ON u.id=h.current_user_id WHERE h.current_user_id IS NOT NULL AND u.id IS NULL',
 'reviews_user'=>'SELECT COUNT(*) AS n FROM registration_reviews r LEFT JOIN users u ON u.id=r.user_id LEFT JOIN users v ON v.id=r.reviewer_id WHERE u.id IS NULL OR v.id IS NULL',
 'sessions_user'=>'SELECT COUNT(*) AS n FROM sessions s LEFT JOIN users u ON u.id=s.user_id WHERE s.user_id IS NOT NULL AND u.id IS NULL'
];
foreach($queries as $name=>$sql){$n=$c->selectOne($sql)->n;echo "$name orphan rows: $n\n";if($n)exit(1);}
echo 'users after testing: '.$c->table('users')->count().PHP_EOL;
echo 'migrations: '.$c->table('migrations')->count().PHP_EOL;
echo 'Engine config: '.$c->getConfig('engine').PHP_EOL;
} catch(Throwable $e){echo 'Verification failed: '.get_class($e).' code '.$e->getCode().PHP_EOL;exit(1);}

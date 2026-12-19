<?php
require dirname(__DIR__,3).'/vendor/autoload.php';
$app=require dirname(__DIR__,3).'/bootstrap/app.php';
$app->make(Illuminate\Contracts\Console\Kernel::class)->bootstrap();
use Illuminate\Support\Facades\DB;
$checks=[
 'residency_house'=>'SELECT COUNT(*) n FROM house_residencies r LEFT JOIN houses h ON h.id=r.house_id WHERE h.id IS NULL',
 'residency_user'=>'SELECT COUNT(*) n FROM house_residencies r LEFT JOIN users u ON u.id=r.user_id WHERE u.id IS NULL',
 'current_occupancy'=>'SELECT COUNT(*) n FROM house_residencies r JOIN houses h ON h.id=r.house_id WHERE r.moved_at IS NULL AND (h.current_user_id IS NULL OR h.current_user_id<>r.user_id)',
 'audit_actor'=>'SELECT COUNT(*) n FROM residency_changes c LEFT JOIN users u ON u.id=c.actor_id WHERE u.id IS NULL',
];
foreach($checks as $label=>$sql){$n=DB::selectOne($sql)->n;echo "$label inconsistencies: $n\n";if($n)exit(1);}
echo 'Live counts: users='.DB::table('users')->count().', houses='.DB::table('houses')->count().', residencies='.DB::table('house_residencies')->count().PHP_EOL;

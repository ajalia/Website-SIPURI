<?php
require dirname(__DIR__,3).'/vendor/autoload.php';$app=require dirname(__DIR__,3).'/bootstrap/app.php';$app->make(Illuminate\Contracts\Console\Kernel::class)->bootstrap();
use Illuminate\Support\Facades\DB;
if(DB::connection()->getDatabaseName()!=='sipuri')throw new RuntimeException('Unexpected database');
$result=['database'=>'sipuri','staff_count'=>DB::table('users')->whereIn('role',['rt','bendahara'])->count(),'active_staff'=>DB::table('users')->whereIn('role',['rt','bendahara'])->where('is_active',true)->count(),'active_rt_numbers'=>DB::table('rts')->where('is_active',true)->orderBy('number')->pluck('number')->all(),'conflicts'=>app(App\Services\StaffAccountService::class)->conflicts()];
file_put_contents(__DIR__.'/staff-preflight.json',json_encode($result,JSON_PRETTY_PRINT|JSON_THROW_ON_ERROR));echo json_encode($result,JSON_PRETTY_PRINT|JSON_THROW_ON_ERROR);

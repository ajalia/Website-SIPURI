<?php
require dirname(__DIR__,3).'/vendor/autoload.php';
$app=require dirname(__DIR__,3).'/bootstrap/app.php';$app->make(Illuminate\Contracts\Console\Kernel::class)->bootstrap();
use Illuminate\Support\Facades\{DB,Auth,View,Route};
use App\Models\User;
use App\Services\DuesService;
use Illuminate\Http\Request;
View::share('errors',new Illuminate\Support\ViewErrorBag);
try {
 if(DB::connection()->getDatabaseName()!=='sipuri')throw new RuntimeException('Unexpected connection');
 foreach(['users','houses','house_residencies','payment_accounts','dues_periods','invoices','payment_submissions','dues_income_entries'] as $table)echo $table.': '.DB::table($table)->count().PHP_EOL;
 $t=User::where('role','bendahara')->where('is_active',true)->first();$u=User::where('role','warga')->where('registration_status','approved')->where('is_active',true)->first();
 $cases=[[$t,'/bendahara',App\Http\Controllers\TreasurerBillingController::class,'dashboard'],[$t,'/bendahara/tagihan',App\Http\Controllers\TreasurerBillingController::class,'index'],[$t,'/bendahara/pembayaran',App\Http\Controllers\TreasurerBillingController::class,'submissions'],[$t,'/bendahara/iuran/buat',App\Http\Controllers\TreasurerBillingController::class,'create'],[$t,'/bendahara/rekening',App\Http\Controllers\TreasurerBillingController::class,'account'],[$u,'/warga',App\Http\Controllers\ResidentBillingController::class,'dashboard'],[$u,'/warga/tagihan',App\Http\Controllers\ResidentBillingController::class,'index']];
 foreach($cases as [$actor,$url,$class,$method]){
  if(!$actor){echo $url.': no existing account for read-only render'.PHP_EOL;continue;}
  Auth::setUser($actor);$request=Request::create($url,'GET');$request->setUserResolver(fn()=>$actor);$route=Route::getRoutes()->match($request);$request->setRouteResolver(fn()=>$route);$app->instance('request',$request);
  $view=$app->call([app($class),$method],['request'=>$request]);$html=$view->render();
  echo $url.': Blade rendered ('.strlen($html).' bytes)'.PHP_EOL;
 }
 try{app(DuesService::class)->targets();echo 'Targets: ready'.PHP_EOL;}catch(Illuminate\Validation\ValidationException $e){echo 'Issuance readiness: '.$e->errors()['targets'][0].PHP_EOL;}
 echo 'Proof disk publicly served: '.(config('filesystems.disks.payment_proofs.serve')?'yes':'no').PHP_EOL;
}catch(Throwable $e){echo 'Verification failed: '.get_class($e).' code '.$e->getCode().PHP_EOL;exit(1);}

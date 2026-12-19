<?php
require dirname(__DIR__,3).'/vendor/autoload.php';
$app=require dirname(__DIR__,3).'/bootstrap/app.php';
$app->make(Illuminate\Contracts\Console\Kernel::class)->bootstrap();
use App\Support\HouseAddress as A;
use Illuminate\Support\Facades\DB;
$issues=[];$updates=[];$keys=[];$owners=[];
foreach(['users','houses','house_residencies'] as $table){
    $q=DB::table($table);
    if($table==='users')$q->where('role','warga');
    foreach($q->get() as $r){
        $b=A::block($r->block);$n=A::number($r->house_number);
        if(!A::valid($b,$n))$issues[]=['table'=>$table,'id'=>$r->id,'issue'=>'invalid address'];
        if($b!==$r->block || $n!==$r->house_number)$updates[]=['table'=>$table,'id'=>$r->id,'block'=>$b,'house_number'=>$n];
        if($table==='houses')$keys[$b.'|'.$n][]=$r->id;
        $user=$table==='users' && $r->registration_status==='pending'?$r->id:($table==='houses'?$r->current_user_id:null);
        if($user)$owners[$b.'|'.$n][(string)$user]=true;
    }
}
foreach($keys as $key=>$ids)if(count($ids)>1)$issues[]=['address'=>$key,'house_ids'=>$ids,'issue'=>'multiple house records normalize to same address'];
foreach($owners as $key=>$ids)if(count($ids)>1)$issues[]=['address'=>$key,'user_ids'=>array_keys($ids),'issue'=>'active/pending address collision'];
echo json_encode(['normalization_changes'=>$updates,'issues'=>$issues],JSON_PRETTY_PRINT|JSON_UNESCAPED_UNICODE).PHP_EOL;

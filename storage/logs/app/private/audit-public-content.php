<?php
require dirname(__DIR__,3).'/vendor/autoload.php';$app=require dirname(__DIR__,3).'/bootstrap/app.php';$app->make(Illuminate\Contracts\Console\Kernel::class)->bootstrap();
use Illuminate\Support\Facades\{DB,Schema};
if(DB::connection()->getDatabaseName()!=='sipuri')throw new RuntimeException('Unexpected database');$matches=[];
foreach(DB::select('SHOW TABLES') as $row){$name=array_values((array)$row)[0];if(preg_match('/content|fasilitas|facility|kuliner|pengurus|banner|profile/i',$name))$matches[]=['table'=>$name,'count'=>DB::table($name)->count(),'columns'=>Schema::getColumnListing($name)];}
echo json_encode(['database'=>'sipuri','existing_content_tables'=>$matches],JSON_PRETTY_PRINT|JSON_THROW_ON_ERROR);file_put_contents(__DIR__.'/content-preflight.json',json_encode($matches,JSON_PRETTY_PRINT|JSON_THROW_ON_ERROR));

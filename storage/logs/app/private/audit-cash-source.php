<?php
require dirname(__DIR__,3).'/vendor/autoload.php';$app=require dirname(__DIR__,3).'/bootstrap/app.php';$app->make(Illuminate\Contracts\Console\Kernel::class)->bootstrap();
use Illuminate\Support\Facades\{DB,Storage,Schema};
if(DB::connection()->getDatabaseName()!=='sipuri')throw new RuntimeException('Unexpected database');
$result=['database'=>DB::connection()->getDatabaseName(),'server'=>DB::selectOne('SELECT VERSION() AS version')->version,'dues_income_count'=>DB::table('dues_income_entries')->count(),'earliest_income'=>DB::table('dues_income_entries')->min('transaction_date'),'cash_schema_present'=>Schema::hasTable('cash_books'),'problems'=>[]];
foreach(DB::table('dues_income_entries as d')->leftJoin('payment_submissions as p','p.id','=','d.payment_submission_id')->leftJoin('invoices as i','i.id','=','d.invoice_id')->select('d.*','p.status as payment_status','p.proof_path','p.invoice_id as payment_invoice','p.amount as payment_amount','p.paid_on','i.status as invoice_status','i.amount as invoice_amount')->get() as $row){
 if($row->payment_status!=='accepted'||$row->invoice_status!=='paid'||(int)$row->payment_invoice!==(int)$row->invoice_id||(int)$row->amount!==(int)$row->payment_amount||(int)$row->amount!==(int)$row->invoice_amount||$row->paid_on!==$row->transaction_date)$result['problems'][]=['income_id'=>$row->id,'issue'=>'relationship/status/amount/date'];
 if(!$row->proof_path||!Storage::disk('payment_proofs')->exists($row->proof_path))$result['problems'][]=['income_id'=>$row->id,'issue'=>'missing_proof'];
}
file_put_contents(__DIR__.'/cash-preflight.json',json_encode($result,JSON_PRETTY_PRINT|JSON_THROW_ON_ERROR));echo json_encode($result,JSON_PRETTY_PRINT|JSON_THROW_ON_ERROR);

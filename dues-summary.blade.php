@props(['summary', 'layout' => 'cards'])
@if($layout === 'statement')
<section class="billing-overview" aria-labelledby="billing-overview-title">
    <header class="billing-overview-header"><h2 id="billing-overview-title">Ringkasan Tagihan</h2></header>
    <div class="billing-overview-body">
        <div class="billing-overview-total">
            <p class="billing-overview-label">Total Belum Lunas</p>
            <strong class="billing-overview-amount">{{ \App\Support\Dues::money($summary['pending']['amount'] + $summary['followup']['amount']) }}</strong>
            <p class="billing-overview-count">{{ $summary['pending']['count'] + $summary['followup']['count'] }} tagihan belum lunas</p>
        </div>
        <dl class="billing-status-list">
            @foreach(['paid' => ['Tagihan Lunas', 'Pembayaran iuran terverifikasi.', 'check'], 'pending' => ['Menunggu Verifikasi', 'Belum menjadi penerimaan kas.', 'clock'], 'followup' => ['Perlu Tindak Lanjut', 'Belum mengirim bukti atau bukti ditolak.', 'info']] as $key => [$title, $description, $icon])
            <div class="billing-status-row billing-status-{{ $key }}">
                <dt><x-login-icon :name="$icon"/><span><span class="billing-status-title">{{ $title }}</span><span class="billing-status-description">{{ $description }}</span></span></dt>
                <dd><span class="billing-status-count">{{ $summary[$key]['count'] }} tagihan</span><strong>{{ \App\Support\Dues::money($summary[$key]['amount']) }}</strong></dd>
            </div>
            @endforeach
        </dl>
    </div>
    <p class="billing-overview-note">Tagihan yang menunggu verifikasi tetap Belum Lunas hingga diterima Bendahara.</p>
</section>
@else
<div class="row g-3 mb-4">@foreach(['paid'=>['Tagihan Lunas','Pembayaran iuran terverifikasi.'],'pending'=>['Menunggu Verifikasi','Belum menjadi penerimaan kas.'],'followup'=>['Perlu Tindak Lanjut','Belum mengirim bukti atau bukti ditolak.']] as $key=>[$title,$description])<div class="col-lg-4"><section class="rt-card finance-stat finance-stat-{{ $key }}"><h2><x-login-icon :name="['paid'=>'check','pending'=>'clock','followup'=>'info'][$key]"/> {{ $title }}</h2><strong>{{ $summary[$key]['count'] }} tagihan</strong><b>{{ \App\Support\Dues::money($summary[$key]['amount']) }}</b><p>{{ $description }}</p></section></div>@endforeach</div>
@endif

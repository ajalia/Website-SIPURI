<article class="public-content-card public-info-card facility-info-card">
@include('content.card-picture',['item'=>$facility])
<h3 class="public-info-title">{{ $facility->name }}</h3>
<p class="public-info-description">{{ $facility->description }}</p>
<div class="public-info-row"><strong>Jam Operasional:</strong> <span>@include('content.public-hours',['times'=>$facility->facilityHours()])</span></div>
<div class="public-info-row"><strong>Jadwal:</strong> <span>@if(filled($facility->facilityScheduleNote())){{ preg_replace('/^\s*(?:Jadwal(?: Penggunaan)?|Jam Operasional)\s*:\s*/iu','',$facility->facilityScheduleNote()) }}@else<span class="public-info-unavailable">Belum tersedia</span>@endif</span></div>
<div class="public-info-row"><strong>Lokasi:</strong> <span>@include('content.public-maps',['mapsUrl'=>$facility->maps_url])</span></div>
</article>

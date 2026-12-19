<article class="public-content-card public-info-card culinary-info-card">
@include('content.card-picture',['item'=>$place])
<h3 class="public-info-title">{{ $place->name }}</h3>
<button type="button" class="culinary-trigger" data-bs-toggle="modal" data-bs-target="#culinary-{{ $place->id }}" aria-label="Lihat usaha {{ $place->name }}"></button>
<p class="public-info-description">{{ $place->description }}</p>
<div class="public-info-row"><strong>Alamat:</strong> <span>@include('content.place-address')</span></div>
<div class="public-info-row"><strong>Jam Operasional:</strong> <span>@include('content.public-hours',['times'=>[$place->opens_at,$place->closes_at]])</span></div>
<div class="public-info-row"><strong>Lokasi:</strong> <span>@include('content.public-maps',['mapsUrl'=>$place->maps_url])</span></div>
<div class="public-info-row"><strong>Menu:</strong> @include('content.public-menu-links')</div>
</article>

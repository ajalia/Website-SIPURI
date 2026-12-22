<div class="business-detail">
@if($place->imageUrl())<div class="business-photo"><img src="{{ $place->imageUrl() }}" alt="{{ $place->name }}"></div>@endif
<div class="business-info"><p class="business-description">{{ $place->description }}</p><dl class="business-facts">
<div><dt>Alamat:</dt><dd>@include('content.place-address')</dd></div>
<div><dt>Jam Operasional:</dt><dd>@include('content.public-hours',['times'=>[$place->opens_at,$place->closes_at]])</dd></div>
<div><dt>Lokasi:</dt><dd>@include('content.public-maps',['mapsUrl'=>$place->maps_url])</dd></div>
<div><dt>Menu:</dt><dd>@include('content.public-menu-links')</dd></div>
</dl></div></div>

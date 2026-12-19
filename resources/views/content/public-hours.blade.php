@php
 $valid=is_array($times??null)&&count($times)===2;
 if($valid)foreach($times as $time)if(!is_string($time)||!preg_match('/^(?:[01][0-9]|2[0-3]):[0-5][0-9]$/',$time))$valid=false;
@endphp
@if($valid){{ str_replace(':','.',$times[0]) }}–{{ str_replace(':','.',$times[1]) }}@else<span class="public-info-unavailable">Belum tersedia</span>@endif

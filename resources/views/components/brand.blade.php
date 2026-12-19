
@props(['href' => null])

<a href="{{ $href ?? route('home') }}"
   {{ $attributes->class(['sipuri-brand']) }}
   aria-label="SIPURI — Beranda">
    <img
        class="sipuri-brand-logo"
        src="{{ asset('assets/images/logo-sipuri.png') }}?v={{ filemtime(public_path('assets/images/logo-sipuri.png')) }}"
        alt="SIPURI — Puri Indah Jatinangor"
        width="2720"
        height="700"
        decoding="async">
</a>

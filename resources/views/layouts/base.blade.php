
<!doctype html>
<html lang="id">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="csrf-token" content="{{ csrf_token() }}">

    <title>@yield('title', 'SIPURI') · SIPURI</title>

    <link rel="stylesheet" href="{{ asset('assets/vendor/bootstrap.min.css') }}">
    <link rel="stylesheet" href="{{ asset('assets/sipuri.css') }}">
    <link rel="stylesheet" href="{{ asset('assets/security.css') }}">

    @stack('styles')

    {{-- Shared portal styling --}}
    <link rel="stylesheet"
        href="{{ asset('assets/portal-common.css') }}?v={{ filemtime(public_path('assets/portal-common.css')) }}">

    {{-- SIPURI branding --}}
    <link rel="stylesheet"
        href="{{ asset('assets/brand.css') }}?v={{ filemtime(public_path('assets/brand.css')) }}">

</head>
<body>

    <a class="skip-link" href="#main">Langsung ke isi</a>

    @yield('shell')

    @auth
        <x-logout-modal/>
    @endauth

    <script src="{{ asset('assets/vendor/bootstrap.bundle.min.js') }}" defer></script>
    <script src="{{ asset('assets/sipuri.js') }}" defer></script>
    <script src="{{ asset('assets/security.js') }}" defer></script>

    @stack('scripts')

</body>
</html>

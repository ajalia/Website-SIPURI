@extends('layouts.auth')
@section('title', 'Buat Kata Sandi Baru')
@section('content')
<section class="login-card stitch-card">
    <div class="text-center"><span class="login-badge">Pemulihan Akun Warga</span><h1>Buat kata sandi baru</h1><p class="login-intro">Setelah berhasil, seluruh sesi lama akan dicabut. Silakan masuk kembali menggunakan username atau email Anda.</p></div>
    @include('partials.messages')
    <p class="form-text">Jika email Anda belum terverifikasi, kepemilikannya akan dikonfirmasi setelah kata sandi baru berhasil disimpan melalui tautan ini.</p>
    <form action="{{ route('password.update') }}" method="post" data-submit-form class="stitch-form">@csrf
        <input type="hidden" name="token" value="{{ $token }}">
        <div class="stitch-field"><label class="form-label" for="email">Email akun Warga</label><input class="form-control" type="email" id="email" name="email" value="{{ $email }}" required readonly maxlength="254" autocomplete="email"></div>
        <x-password-input name="password" label="Kata Sandi Baru" :help="\App\Support\PasswordPolicy::HELP"/>
        <x-password-input name="password_confirmation" label="Konfirmasi Kata Sandi Baru" placeholder="Ulangi kata sandi baru"/>
        <x-submit-button class="w-100" icon="lock" busy="Menyimpan…">Simpan Kata Sandi Baru</x-submit-button>
    </form>
    <p class="text-center mt-4 mb-0"><a href="{{ route('password.help') }}">Minta tautan pemulihan baru</a></p>
</section>
@endsection

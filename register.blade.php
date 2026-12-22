@extends('layouts.auth')
@section('title','Daftar sebagai Warga')
@section('card-width','stitch-wide')
@section('content')
<section class="login-card stitch-card">
    <div class="text-center"><span class="login-badge"><x-login-icon name="shield"/> Portal Layanan Warga</span><h1>Daftar sebagai Warga</h1><p class="login-intro">Buat akun untuk mengakses layanan warga Puri Indah.</p></div>
    @include('partials.messages')
    <form action="{{ route('register.store') }}" method="post" data-submit-form class="stitch-form">@csrf
        @include('partials.resident-fields',['resident'=>null])
        <div class="stitch-field"><label class="form-label" for="email">Email <span class="required">*</span></label><input class="form-control @error('email') is-invalid @enderror" id="email" name="email" type="email" value="{{ old('email') }}" placeholder="nama@contoh.com" required maxlength="254" autocomplete="email" autocapitalize="none" spellcheck="false" aria-describedby="email-help @error('email') email-error @enderror" @error('email') aria-invalid="true" @enderror><div class="form-text" id="email-help">Gunakan email yang dapat Anda akses. Tautan verifikasi dan pemulihan kata sandi akan dikirim ke alamat ini. Login dapat menggunakan username atau email terdaftar.</div>@error('email')<div class="field-error" id="email-error">{{ $message }}</div>@enderror</div>
        <div class="stitch-field"><label class="form-label" for="username">Username <span class="required">*</span></label><div class="position-relative"><input class="form-control @error('username') is-invalid @enderror" id="username" name="username" value="{{ old('username') }}" placeholder="Buat username akun" required minlength="3" maxlength="50" autocomplete="username" autocapitalize="none" spellcheck="false" aria-describedby="@error('username') username-error @enderror" @error('username') aria-invalid="true" @enderror><span class="login-input-icon"><x-login-icon name="person"/></span></div>@error('username')<div class="field-error" id="username-error">{{ $message }}</div>@enderror</div>
        <x-password-input :show-required-note="false" name="password" label="Kata Sandi" :help="\App\Support\PasswordPolicy::HELP"/>
        <x-password-input :show-required-note="false" name="password_confirmation" label="Konfirmasi Kata Sandi" placeholder="Ulangi kata sandi"/>
        <x-submit-button class="w-100" icon="person" busy="Mengirim…">Daftar</x-submit-button>
    </form>
    <p class="text-center mt-4 mb-4">Sudah punya akun? <a href="{{ route('login') }}">Masuk</a></p>
    <x-notice icon="support" class="stitch-help">Butuh bantuan pendaftaran? Hubungi pengurus RT lingkungan Anda.</x-notice>
</section>
@endsection

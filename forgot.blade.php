@extends('layouts.auth')
@section('title','Lupa Kata Sandi')
@section('content')
<section class="login-card stitch-card">
    <div class="text-center"><div class="stitch-status-icon"><x-login-icon name="lock"/></div><h1>Lupa kata sandi?</h1><p class="login-intro">Masukkan email terdaftar untuk menerima tautan pengaturan ulang kata sandi.</p></div>
    @include('partials.messages')
    <form action="{{ route('password.email') }}" method="post" data-submit-form class="stitch-form">@csrf
        <div class="stitch-field"><label class="form-label" for="email">Email terdaftar <span class="required">*</span></label><input class="form-control @error('email') is-invalid @enderror" type="email" id="email" name="email" value="{{ old('email') }}" required maxlength="254" autocomplete="email" autocapitalize="none" spellcheck="false" placeholder="Email akun Warga" aria-describedby="email-help"><div id="email-help" class="form-text">Tautan berlaku satu kali selama 60 menit.</div></div>
        <x-submit-button class="w-100" icon="lock" busy="Mengirim…">Kirim Tautan Pemulihan</x-submit-button>
    </form>
    <div class="mt-4"><x-notice title="Belum menerima email?">Periksa alamat email dan folder spam. Tunggu satu menit sebelum mengirim ulang.</x-notice></div>
    <a class="btn btn-outline-secondary w-100" href="{{ route('login') }}">Kembali ke Halaman Masuk</a>
</section>
@endsection

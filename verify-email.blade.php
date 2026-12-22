@extends('layouts.auth')
@section('title', 'Verifikasi Email')
@section('card-width', 'stitch-wide')
@section('content')
<section class="login-card stitch-card">
    <div class="text-center"><span class="login-badge">Keamanan Akun Warga</span><h1>Verifikasi email Anda</h1><p class="login-intro">Konfirmasikan kepemilikan email untuk melengkapi akses layanan Warga.</p></div>
    @include('partials.messages')
    @if($user->email)
        <p>Tautan verifikasi ditujukan ke <strong>{{ $user->email }}</strong>. Silakan buka tautan dari kotak masuk atau folder spam. Tautan berlaku selama 60 menit.</p>
        <form action="{{ route('verification.send') }}" method="post" data-submit-form>@csrf<x-submit-button class="w-100" busy="Mengirim…">Kirim Ulang Verifikasi</x-submit-button></form>
        <p class="form-text mt-3">Belum menerima email atau alamat tidak sesuai? Anda dapat memperbarui email melalui Pengaturan Akun dengan memasukkan kata sandi saat ini.</p>
        <x-notice title="Ingin membuat kata sandi baru?">Kirim Ulang Verifikasi hanya mengirim tautan konfirmasi email. Untuk mengganti kata sandi yang terlupa, gunakan tautan pemulihan berikut; email tidak perlu diverifikasi terlebih dahulu.</x-notice>
        <a class="btn btn-primary w-100 mt-3" href="{{ route('password.help') }}">Lupa Kata Sandi / Kirim Tautan Pemulihan</a>
    @else
        <x-notice title="Tambahkan email terlebih dahulu">Akun Anda belum memiliki alamat email. Silakan buka Pengaturan Akun, masukkan email yang dapat Anda akses, lalu konfirmasikan menggunakan kata sandi saat ini.</x-notice>
    @endif
    <a class="btn btn-outline-secondary w-100 mt-3" href="{{ route('account.settings') }}">Pengaturan Akun</a>
    @unless($user->isApproved())<a class="d-block text-center mt-3" href="{{ route('registration.status') }}">Lihat Status Pendaftaran</a>@endunless
    <p class="form-text mt-4 mb-0">Verifikasi email tidak menggantikan persetujuan RT. Pendaftaran yang menunggu atau ditolak tetap perlu diproses oleh pengurus RT.</p>
</section>
@endsection

@extends('layouts.auth')
@section('title',$content->name)
@push('styles')<link rel="stylesheet" href="{{ asset('assets/public-content.css') }}?v={{ filemtime(public_path('assets/public-content.css')) }}">@endpush
@section('content')<section class="public-section public-width"><a href="{{ route('home') }}#kuliner">Kembali ke Kuliner</a><h1>{{ $content->name }}</h1>@include('content.place-body',['place'=>$content])</section>@endsection

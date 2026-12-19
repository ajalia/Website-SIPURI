<?php

namespace App\Notifications;

use Illuminate\Auth\Notifications\VerifyEmail;
use Illuminate\Notifications\Messages\MailMessage;
use Illuminate\Support\Facades\URL;

class ResidentVerifyEmail extends VerifyEmail
{
    protected function verificationUrl($notifiable)
    {
        $path = URL::temporarySignedRoute('verification.verify', now()->addMinutes(60), [
            'id' => $notifiable->getKey(),
            'hash' => sha1($notifiable->getEmailForVerification()),
        ], absolute: false);

        // Use the configured site origin, never an incoming Host header.
        return rtrim(config('app.url'), '/').$path;
    }

    protected function buildMailMessage($url)
    {
        return (new MailMessage)->subject('Verifikasi Email Akun SIPURI')
            ->greeting('Yth. Warga Puri Indah,')
            ->line('Silakan konfirmasikan kepemilikan alamat email untuk akun SIPURI Anda.')
            ->action('Verifikasi Email', $url)
            ->line('Tautan ini berlaku selama 60 menit. Verifikasi email tidak menggantikan persetujuan pendaftaran oleh pengurus RT.')
            ->line('Apabila Anda tidak mendaftarkan atau mengubah email akun SIPURI, abaikan email ini.')
            ->salutation('Pengelola SIPURI');
    }
}

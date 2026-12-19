<?php

namespace App\Notifications;

use Illuminate\Auth\Notifications\ResetPassword;
use Illuminate\Notifications\Messages\MailMessage;

class ResidentResetPassword extends ResetPassword
{
    protected function resetUrl($notifiable)
    {
        return rtrim(config('app.url'), '/').route('password.reset', [
            'token' => $this->token,
            'email' => $notifiable->getEmailForPasswordReset(),
        ], false);
    }

    public function toMail($notifiable)
    {
        return (new MailMessage)->subject('Pemulihan Kata Sandi Akun SIPURI')
            ->greeting('Yth. Warga Puri Indah,')
            ->line('Kami menerima permintaan untuk mengatur ulang kata sandi akun SIPURI Anda.')
            ->line('Username akun SIPURI Anda: `'.$notifiable->username.'`')
            ->action('Buat Kata Sandi Baru', $this->resetUrl($notifiable))
            ->line('Tautan ini hanya dapat digunakan satu kali dan berlaku selama '.config('auth.passwords.users.expire').' menit.')
            ->line('Setelah berhasil, silakan masuk kembali menggunakan username dan kata sandi baru. Jangan bagikan tautan ini kepada siapa pun.')
            ->line('Apabila Anda tidak meminta pemulihan kata sandi, abaikan email ini.')
            ->salutation('Pengelola SIPURI');
    }
}

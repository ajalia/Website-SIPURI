<?php

namespace App\Services;

use App\Models\User;
use App\Notifications\ResidentResetPassword;
use App\Notifications\ResidentVerifyEmail;
use Illuminate\Notifications\Notification;
use Illuminate\Support\Facades\Log;
use Throwable;

class AccountMailService
{
    public function ready(): bool
    {
        $transport = config('mail.mailers.'.config('mail.default').'.transport');
        if ($transport === 'smtp') {
            $smtp = config('mail.mailers.'.config('mail.default'));
            if (empty($smtp['host']) || ! filter_var(config('mail.from.address'), FILTER_VALIDATE_EMAIL)) {
                return false;
            }
            if ($smtp['host'] === 'smtp.gmail.com' && (empty($smtp['username']) || empty($smtp['password']))) {
                return false;
            }
        }

        // Do not expose recovery links through the development log or a log fallback.
        return in_array($transport, ['smtp', 'sendmail', 'ses', 'ses-v2', 'postmark', 'resend', 'mailgun'], true)
            || (app()->environment('testing') && $transport === 'array');
    }

    public function sendVerification(User $user): bool
    {
        return $this->send($user, new ResidentVerifyEmail);
    }

    public function sendReset(User $user, #[\SensitiveParameter] string $token): bool
    {
        return $this->send($user, new ResidentResetPassword($token));
    }

    private function send(User $user, Notification $notification): bool
    {
        if (! $this->ready()) {
            return false;
        }

        try {
            $user->notify($notification);

            return true;
        } catch (Throwable $exception) {
            // Never log the message, notification, token, recipient, or SMTP credentials.
            Log::warning('Pengiriman email keamanan SIPURI gagal.', ['type' => get_class($exception)]);

            return false;
        }
    }
}

<?php

namespace App\Http\Controllers;

use App\Enums\Role;
use App\Models\User;
use App\Services\AccountMailService;
use App\Services\CredentialService;
use App\Support\PasswordPolicy;
use Illuminate\Auth\Events\PasswordReset;
use Illuminate\Auth\Events\Verified;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Password;
use Illuminate\Support\Facades\RateLimiter;
use Illuminate\Validation\ValidationException;
use Throwable;

class ResidentPasswordController extends Controller
{
    public const SENT_MESSAGE = 'Jika email tersebut terdaftar pada akun Warga aktif, tautan pemulihan kata sandi akan dikirim ke alamat tersebut. Silakan periksa kotak masuk dan folder spam. Email tidak perlu diverifikasi terlebih dahulu untuk meminta tautan ini. Jika belum menerima email, tunggu satu menit sebelum mengirim ulang permintaan.';

    public function request()
    {
        return response()->view('auth.forgot')->header('Cache-Control', 'private, no-store');
    }

    public function send(Request $request, AccountMailService $mail)
    {
        $email = $this->email($request);
        if (! $mail->ready()) {
            return back()->withErrors(['email' => 'Layanan pengiriman email sedang tidak tersedia. Silakan coba kembali beberapa saat lagi.']);
        }

        $key = 'resident-reset:'.hash('sha256', $email);
        if (! RateLimiter::tooManyAttempts($key, 1)) {
            RateLimiter::hit($key, 60);
            try {
                Password::broker()->sendResetLink($this->credentials($email));
            } catch (Throwable) {
                // A failed delivery must not leave a usable recovery token.
                DB::table(config('auth.passwords.users.table'))->where('email', $email)->delete();
                RateLimiter::clear($key);
            }
        }

        // Same response for unknown, disabled, staff, and eligible accounts.
        return back()->with('success', self::SENT_MESSAGE);
    }

    public function edit(Request $request, string $token)
    {
        abort_unless(strlen($token) === 64 && ctype_xdigit($token), 404);
        $email = is_string($request->query('email')) ? $request->query('email') : '';

        return response()->view('auth.reset-password', compact('token', 'email'))->withHeaders([
            'Cache-Control' => 'private, no-store', 'Referrer-Policy' => 'no-referrer',
            'X-Frame-Options' => 'DENY', 'X-Robots-Tag' => 'noindex, nofollow',
        ]);
    }

    public function update(Request $request, CredentialService $service)
    {
        $email = $this->email($request);
        $data = $request->validate([
            'token' => ['required', 'string', 'size:64', 'regex:/\A[a-f0-9]{64}\z/'],
            'password' => PasswordPolicy::rules(),
        ], PasswordPolicy::messages());
        $resetUser = null;
        $newlyVerified = false;
        $status = DB::transaction(function () use ($email, $data, $service, &$resetUser, &$newlyVerified) {
            // Serialize validation, password change, and token deletion for single use.
            $user = User::where('email', $email)->lockForUpdate()->first();
            if (! $user || $user->role !== Role::Resident || ! $user->is_active) {
                return Password::INVALID_TOKEN;
            }

            return Password::broker()->reset($this->credentials($email) + $data, function (User $user, string $password) use ($service, &$resetUser, &$newlyVerified) {
                $newlyVerified = ! $user->hasVerifiedEmail();
                $service->resetUsingEmail($user, $password);
                $resetUser = $user;
            });
        }, 3);

        if ($status !== Password::PASSWORD_RESET) {
            throw ValidationException::withMessages(['email' => 'Tautan pemulihan tidak valid, sudah digunakan, atau telah kedaluwarsa. Silakan minta tautan baru.']);
        }
        if ($newlyVerified) {
            event(new Verified($resetUser));
        }
        event(new PasswordReset($resetUser));
        // A signed-in resident can recover from the verification screen as well.
        if ($request->user()) {
            Auth::guard('web')->logoutCurrentDevice();
        }
        $request->session()->invalidate();
        $request->session()->regenerateToken();

        return redirect()->route('login')->with('success', 'Kata sandi berhasil diperbarui. Semua sesi lama telah dicabut. Silakan masuk menggunakan username dan kata sandi baru.');
    }

    private function email(Request $request): string
    {
        if (is_string($request->input('email'))) {
            $request->merge(['email' => mb_strtolower(trim($request->input('email')))]);
        }

        return $request->validate(['email' => ['required', 'string', 'email:rfc', 'max:254']], [
            'email.required' => 'Alamat email wajib diisi.', 'email.email' => 'Masukkan alamat email yang valid.',
        ])['email'];
    }

    private function credentials(string $email): array
    {
        return ['email' => $email, 'role' => Role::Resident->value, 'is_active' => true];
    }
}

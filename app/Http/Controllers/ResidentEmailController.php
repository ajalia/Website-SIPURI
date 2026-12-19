<?php

namespace App\Http\Controllers;

use App\Enums\Role;
use App\Models\User;
use App\Services\CredentialService;
use Illuminate\Auth\Events\Verified;
use Illuminate\Database\UniqueConstraintViolationException;
use Illuminate\Foundation\Auth\EmailVerificationRequest;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Validation\Rule;
use Illuminate\Validation\ValidationException;

class ResidentEmailController extends Controller
{
    public function notice(Request $request)
    {
        abort_unless($request->user()->role === Role::Resident, 403);
        if ($request->user()->hasVerifiedEmail()) {
            return redirect()->route('dashboard');
        }

        return response()->view('auth.verify-email', ['user' => $request->user()])
            ->withHeaders(['Cache-Control' => 'private, no-store', 'Referrer-Policy' => 'no-referrer']);
    }

    public function resend(Request $request)
    {
        $user = $request->user();
        abort_unless($user->role === Role::Resident, 403);
        if ($user->hasVerifiedEmail()) {
            return redirect()->route('dashboard');
        }
        if (! $user->email) {
            return redirect()->route('account.settings')->withErrors(['email' => 'Silakan tambahkan alamat email terlebih dahulu.']);
        }

        return $user->sendEmailVerificationNotification()
            ? back()->with('success', 'Tautan verifikasi telah dikirim. Silakan periksa kotak masuk dan folder spam. Tautan berlaku selama 60 menit.')
            : back()->withErrors(['email' => 'Email belum dapat dikirim. Silakan coba kembali atau hubungi pengurus.']);
    }

    public function verify(EmailVerificationRequest $request)
    {
        $verified = DB::transaction(function () use ($request) {
            $user = User::whereKey($request->user()->id)->lockForUpdate()->firstOrFail();
            abort_unless($user->role === Role::Resident && $user->is_active && $user->email
                && hash_equals(sha1($user->getEmailForVerification()), (string) $request->route('hash')), 403);
            if ($user->hasVerifiedEmail()) {
                return null;
            }
            $user->markEmailAsVerified();

            return $user;
        }, 3);

        if ($verified) {
            event(new Verified($verified));
        }

        return redirect()->route('dashboard')->with('success', 'Email berhasil diverifikasi. Akses layanan Warga tetap mengikuti persetujuan pengurus RT.');
    }

    public function update(Request $request, CredentialService $credentials)
    {
        abort_unless($request->user()->role === Role::Resident, 403);
        if (is_string($request->input('email'))) {
            $request->merge(['email' => mb_strtolower(trim($request->input('email')))]);
        }
        $data = $request->validate([
            'email' => ['required', 'string', 'email:rfc', 'max:254', Rule::unique('users', 'email')->ignore($request->user()->id)],
            'email_password' => ['required', 'string', 'max:128'],
        ], [
            'email.required' => 'Alamat email wajib diisi.',
            'email.email' => 'Masukkan alamat email yang valid.',
            'email.unique' => 'Email tidak dapat digunakan. Silakan gunakan email lain.',
            'email_password.required' => 'Masukkan kata sandi saat ini untuk mengonfirmasi perubahan email.',
        ]);

        try {
            $user = $credentials->changeRecoveryEmail($request->user(), $data['email_password'], $data['email']);
        } catch (UniqueConstraintViolationException) {
            throw ValidationException::withMessages(['email' => 'Email tidak dapat digunakan. Silakan gunakan email lain.']);
        }
        app(AccountSecurityController::class)->retainCurrentSession($request, $user);

        return $user->sendEmailVerificationNotification()
            ? redirect()->route('verification.notice')->with('success', 'Email telah disimpan dan tautan verifikasi telah dikirim. Silakan periksa kotak masuk Anda.')
            : redirect()->route('verification.notice')->withErrors(['email' => 'Email telah disimpan, tetapi tautan belum dapat dikirim. Silakan coba Kirim Ulang Verifikasi atau hubungi pengurus.']);
    }
}

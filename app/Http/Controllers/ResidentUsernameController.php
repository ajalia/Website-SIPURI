<?php

namespace App\Http\Controllers;

use App\Enums\Role;
use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\RateLimiter;

class ResidentUsernameController extends Controller
{
    public function request()
    {
        return $this->page();
    }

    public function lookup(Request $request)
    {
        if (is_string($request->input('email'))) {
            $request->merge(['email' => mb_strtolower(trim($request->input('email')))]);
        }
        $email = $request->validate(['email' => ['required', 'string', 'email:rfc', 'max:254']], [
            'email.required' => 'Alamat email wajib diisi.',
            'email.email' => 'Masukkan alamat email yang valid.',
            'email.max' => 'Alamat email terlalu panjang.',
        ])['email'];

        $key = 'resident-username:'.hash('sha256', $email);
        if (RateLimiter::tooManyAttempts($key, 3)) {
            $seconds = max(1, RateLimiter::availableIn($key));

            return $this->page(['email' => $email, 'limitMessage' => 'Terlalu banyak pencarian untuk email ini. Silakan coba kembali dalam '.$seconds.' detik.'], 429)
                ->header('Retry-After', $seconds);
        }
        RateLimiter::hit($key, 60);

        // Only the requested username is returned; no email, credential, or role mutation.
        $username = User::where('email', $email)->where('role', Role::Resident->value)
            ->where('is_active', true)->value('username');

        return $this->page(compact('email', 'username') + ['lookedUp' => true]);
    }

    private function page(array $data = [], int $status = 200)
    {
        // The result exists only in this POST response, never in URL or session flash.
        return response()->view('auth.forgot-username', $data + [
            'email' => '', 'username' => null, 'lookedUp' => false, 'limitMessage' => null,
        ], $status)->withHeaders([
            'Cache-Control' => 'private, no-store', 'Referrer-Policy' => 'no-referrer',
            'X-Frame-Options' => 'DENY', 'X-Robots-Tag' => 'noindex, nofollow',
        ]);
    }
}

<?php

require dirname(__DIR__, 3).'/vendor/autoload.php';
$root = dirname(__DIR__, 3);
chdir($root);
try {
    Dotenv\Dotenv::parse(file_get_contents($root.'/.env'));
} catch (Throwable) {
    echo "Konfigurasi .env belum valid; detail rahasia tidak ditampilkan.\n";
    exit(2);
}
$app = require $root.'/bootstrap/app.php';
$app->make(Illuminate\Contracts\Console\Kernel::class)->bootstrap();
try {
    $email = mb_strtolower(trim($argv[1] ?? ''));
    if (! filter_var($email, FILTER_VALIDATE_EMAIL)) {
        throw new RuntimeException('Email target wajib diisi.');
    }
    $user = App\Models\User::where('email', $email)->first();
    if (! $user || $user->role !== App\Enums\Role::Resident || ! $user->is_active) {
        echo "TARGET_NOT_ELIGIBLE: Tidak ditemukan akun Warga aktif dengan email pengujian yang diberikan. Tidak ada email dikirim.\n";
        exit(3);
    }
    echo 'Akun Warga aktif ditemukan. Email terverifikasi: '.($user->hasVerifiedEmail() ? 'ya' : 'belum').PHP_EOL;
    if (! in_array('--send', $argv, true)) {
        echo "Pemeriksaan saja; tidak ada email dikirim.\n";
        exit;
    }
    $base = rtrim(config('app.url'), '/');
    $host = parse_url($base, PHP_URL_HOST);
    if (! in_array($host, ['127.0.0.1', 'localhost'], true)) {
        throw new RuntimeException('Pengujian ini hanya untuk server lokal.');
    }
    $before = Illuminate\Support\Facades\DB::table(config('auth.passwords.users.table'))->where('email', $email)->first();
    $client = new GuzzleHttp\Client(['cookies' => new GuzzleHttp\Cookie\CookieJar, 'timeout' => 40, 'http_errors' => false]);
    $page = $client->get($base.'/lupa-kata-sandi');
    $html = (string) $page->getBody();
    if ($page->getStatusCode() !== 200 || ! preg_match('/<meta name="csrf-token" content="([^"]+)"/', $html, $match)) {
        throw new RuntimeException('Halaman pemulihan atau sesi CSRF tidak tersedia.');
    }
    $response = $client->post($base.'/lupa-kata-sandi', ['allow_redirects' => false,
        'headers' => ['Referer' => $base.'/lupa-kata-sandi'],
        'form_params' => ['email' => $email, '_token' => html_entity_decode($match[1], ENT_QUOTES)]]);
    $after = Illuminate\Support\Facades\DB::table(config('auth.passwords.users.table'))->where('email', $email)->first();
    if ($response->getStatusCode() !== 302 || ! $after || ($before && hash_equals($before->token, $after->token))) {
        echo 'LIVE_RESET_NOT_CONFIRMED: HTTP '.$response->getStatusCode().'; token baru yang berhasil dikirim belum terkonfirmasi. Periksa throttle dan layanan email.'.PHP_EOL;
        exit(4);
    }
    if ($user->getRawOriginal('password') !== $user->fresh()->getRawOriginal('password')) {
        throw new RuntimeException('Pengujian pengiriman tidak boleh mengubah kata sandi.');
    }
    echo "LIVE_RESET_ACCEPTED: Permintaan melalui website berhasil; notifikasi pemulihan diterima transport email. Kata sandi akun tidak diubah.\n";
} catch (Throwable $exception) {
    echo 'LIVE_RESET_FAILURE: '.get_class($exception).' code '.$exception->getCode().'. Detail rahasia tidak ditampilkan.'.PHP_EOL;
    exit(1);
}

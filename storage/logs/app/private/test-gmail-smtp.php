<?php

require dirname(__DIR__, 3).'/vendor/autoload.php';
$root = dirname(__DIR__, 3);
chdir($root);
try {
    Dotenv\Dotenv::parse(file_get_contents($root.'/.env'));
} catch (Throwable) {
    echo "SMTP_TEST_FAILURE=ENV_FORMAT\nPenulisan .env belum valid; detail yang dapat memuat rahasia tidak ditampilkan.\n";
    exit(2);
}
$app = require $root.'/bootstrap/app.php';
$app->make(Illuminate\Contracts\Console\Kernel::class)->bootstrap();
$transport = null;
try {
    if (config('mail.default') !== 'smtp'
        || config('mail.mailers.smtp.host') !== 'smtp.gmail.com'
        || ! filter_var(config('mail.mailers.smtp.username'), FILTER_VALIDATE_EMAIL)
        || ! app(App\Services\AccountMailService::class)->ready()) {
        echo "STOP: Konfigurasi Gmail pengirim belum sesuai.\n";
        exit(2);
    }
    $transport = Illuminate\Support\Facades\Mail::mailer('smtp')->getSymfonyTransport();
    if (strlen(config('mail.mailers.smtp.password', '')) !== 16) {
        echo "SMTP_TEST_FAILURE=APP_PASSWORD_FORMAT\nApp password belum sesuai format 16 karakter. Tidak ada koneksi atau email yang dikirim.\n";
        exit(2);
    }
    $transport->setRequireTls(true);
    $transport->start();
    echo "SMTP Gmail: koneksi, TLS, dan autentikasi berhasil.\n";
    if (in_array('--send-self', $argv, true)) {
        $sender = config('mail.mailers.smtp.username');
        Illuminate\Support\Facades\Mail::mailer('smtp')->raw(
            'Ini adalah email pengujian SIPURI. Konfigurasi pengiriman email berhasil digunakan. Email ini tidak berisi tautan verifikasi atau pemulihan dan tidak memerlukan tindakan.',
            fn ($message) => $message->to($sender)->subject('Uji Pengiriman Email SIPURI')
        );
        echo "Email uji ke alamat pengirim yang dikonfigurasi diterima oleh server SMTP Gmail.\n";
    } else {
        echo "Tidak ada email yang dikirim.\n";
    }
} catch (Throwable $exception) {
    // Inspect only to classify; never expose SMTP replies, credentials, or trace.
    $detail = strtolower($exception->getMessage());
    if (preg_match('/certificate|ssl operation|tls.*failed|crypto/', $detail)) {
        echo "SMTP_TEST_FAILURE=TLS_CERTIFICATE\nVerifikasi sertifikat TLS gagal.\n";
    } elseif (preg_match('/535|534|authentication|authenticate|username and password/', $detail)) {
        echo "SMTP_TEST_FAILURE=AUTHENTICATION\nGmail menolak autentikasi. Periksa app password untuk akun pengirim tersebut.\n";
        if (str_contains($detail, '5.7.9') || str_contains($detail, 'application-specific password required')) {
            echo "AUTH_REASON=APP_PASSWORD_REQUIRED\n";
        } elseif (str_contains($detail, '5.7.8') || str_contains($detail, 'badcredentials')) {
            echo "AUTH_REASON=CREDENTIALS_NOT_ACCEPTED\n";
        } elseif (str_contains($detail, '5.7.14') || str_contains($detail, 'web browser')) {
            echo "AUTH_REASON=ACCOUNT_REVIEW_REQUIRED\n";
        }
    } elseif (preg_match('/timed out|timeout|refused|resolve|getaddrinfo|network|permission denied|socket|connection could not/', $detail)) {
        echo "SMTP_TEST_FAILURE=NETWORK\nKoneksi jaringan ke SMTP Gmail belum berhasil.\n";
    } else {
        echo 'SMTP_TEST_FAILURE=OTHER; type='.get_class($exception).'; code='.$exception->getCode().PHP_EOL;
    }
    exit(1);
} finally {
    if ($transport) {
        try {
            $transport->stop();
        } catch (Throwable) {
            // No sensitive diagnostics on shutdown.
        }
    }
}

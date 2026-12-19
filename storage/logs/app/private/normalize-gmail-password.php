<?php

require dirname(__DIR__, 3).'/vendor/autoload.php';
$root = dirname(__DIR__, 3);
$path = $root.'/.env';
$contents = file_get_contents($path);
// Repair display spacing before parsing: dotenv errors can otherwise quote secrets.
$candidate = preg_replace_callback('/^MAIL_PASSWORD=([^\r\n]*)/m', static function ($match) {
    $raw = trim(trim($match[1]), "\"'");
    if (! preg_match('/\A[a-z]+(?:[ \t]+[a-z]+)*\z/i', $raw)) {
        return $match[0];
    }

    return 'MAIL_PASSWORD="'.preg_replace('/[ \t]+/', '', $raw).'"';
}, $contents);
try {
    $values = Dotenv\Dotenv::parse($candidate);
} catch (Throwable) {
    echo "Konfigurasi .env belum valid. Periksa penulisan isian secara lokal; detail yang dapat memuat rahasia tidak ditampilkan.\n";
    exit(2);
}
if (($values['MAIL_HOST'] ?? '') === 'smtp.gmail.com') {
    if ($candidate !== $contents) {
        file_put_contents($path, $candidate, LOCK_EX);
        echo "Penulisan app password Gmail dirapikan tanpa menampilkan nilainya.\n";
    }
    if (strlen($values['MAIL_PASSWORD'] ?? '') !== 16) {
        echo "App password belum sesuai format 16 karakter. Silakan salin ulang kode lengkap dari Google.\n";
        exit(3);
    }
}
echo "Penulisan konfigurasi email valid; nilai password tidak ditampilkan.\n";

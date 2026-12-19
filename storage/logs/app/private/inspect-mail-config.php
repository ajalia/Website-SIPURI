<?php

require dirname(__DIR__, 3).'/vendor/autoload.php';
$root = dirname(__DIR__, 3);
try {
    Dotenv\Dotenv::parse(file_get_contents($root.'/.env'));
} catch (Throwable) {
    echo "Konfigurasi .env belum valid; detail yang dapat memuat rahasia tidak ditampilkan.\n";
    exit(2);
}
$app = require $root.'/bootstrap/app.php';
$app->make(Illuminate\Contracts\Console\Kernel::class)->bootstrap();
$mailer = config('mail.default');
$smtp = config('mail.mailers.'.$mailer, []);
echo 'Mailer: '.$mailer.PHP_EOL;
echo 'SMTP host: '.($smtp['host'] ?? '(absent)').PHP_EOL;
echo 'SMTP port: '.($smtp['port'] ?? '(absent)').PHP_EOL;
echo 'SMTP scheme: '.($smtp['scheme'] ?? '(default)').PHP_EOL;
echo 'MAIL_USERNAME contains an email: '.(filter_var($smtp['username'] ?? '', FILTER_VALIDATE_EMAIL) ? 'yes' : 'no').PHP_EOL;
echo 'MAIL_PASSWORD configured: '.(filled($smtp['password'] ?? null) ? 'yes' : 'no').PHP_EOL;
echo 'Gmail app password has 16 characters: '.(strlen($smtp['password'] ?? '') === 16 ? 'yes' : 'no').PHP_EOL;
echo 'MAIL_FROM_ADDRESS contains an email: '.(filter_var(config('mail.from.address'), FILTER_VALIDATE_EMAIL) ? 'yes' : 'no').PHP_EOL;
echo 'Cached configuration: '.(file_exists($root.'/bootstrap/cache/config.php') ? 'yes' : 'no').PHP_EOL;

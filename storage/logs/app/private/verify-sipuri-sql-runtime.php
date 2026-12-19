<?php

require dirname(__DIR__, 3).'/vendor/autoload.php';
$root = dirname(__DIR__, 3);
chdir($root);
$app = require $root.'/bootstrap/app.php';
$app->make(Illuminate\Contracts\Console\Kernel::class)->bootstrap();
try {
    $db = Illuminate\Support\Facades\DB::connection();
    if ($db->getDriverName() !== 'mariadb' || $db->getPdo()->query('SELECT DATABASE()')->fetchColumn() !== 'sipuri') {
        throw new RuntimeException('Unexpected active connection.');
    }
    $sessionBefore = $db->table('sessions')->count();
    $context = stream_context_create(['http' => ['timeout' => 10, 'ignore_errors' => true]]);
    $html = file_get_contents('http://127.0.0.1:8013/daftar', false, $context);
    if ($html === false || ! str_contains($html, 'name="email"') || ! str_contains($http_response_header[0] ?? '', '200')) {
        throw new RuntimeException('Registration page did not respond successfully.');
    }
    $sessionAfter = $db->table('sessions')->count();
    echo "Active application database: mariadb / sipuri\nRegistration page: HTTP 200, email field present\n";
    echo 'HTTP request saved a session in SQL sipuri: '.($sessionAfter > $sessionBefore ? 'yes' : 'not observed').PHP_EOL;
    if (config('session.driver') === 'database' && $sessionAfter <= $sessionBefore) {
        exit(2);
    }
} catch (Throwable $exception) {
    echo 'Runtime verification failed: '.get_class($exception).' code '.$exception->getCode().PHP_EOL;
    exit(1);
}

<?php

require dirname(__DIR__, 3).'/vendor/autoload.php';
$root = dirname(__DIR__, 3);
chdir($root);
$app = require $root.'/bootstrap/app.php';
$app->make(Illuminate\Contracts\Console\Kernel::class)->bootstrap();
try {
    $target = array_replace(config('database.connections.mysql'), ['url' => null, 'database' => 'sipuri']);
    config(['database.connections.sipuri_target' => $target]);
    $db = Illuminate\Support\Facades\DB::connection('sipuri_target');
    $pdo = $db->getPdo();
    echo 'Application connection: '.config('database.default').PHP_EOL;
    echo 'SQL target: '.$pdo->query('SELECT DATABASE()')->fetchColumn().PHP_EOL;
    echo 'SQL server: '.$pdo->query('SELECT VERSION()')->fetchColumn().PHP_EOL;
    $tables = $pdo->query('SHOW TABLES')->fetchAll(PDO::FETCH_COLUMN);
    echo 'Tables: '.count($tables).PHP_EOL;
    if (! in_array('migrations', $tables, true)) {
        echo "Migration repository: absent\n";
        exit(2);
    }
    $ran = $db->table('migrations')->pluck('migration')->all();
    $files = array_map(fn ($file) => basename($file, '.php'), glob($root.'/database/migrations/*.php'));
    echo 'Pending migrations: '.json_encode(array_values(array_diff($files, $ran)), JSON_THROW_ON_ERROR).PHP_EOL;
    echo 'Email column present: '.($db->getSchemaBuilder()->hasColumn('users', 'email') ? 'yes' : 'no').PHP_EOL;
    echo 'Verified timestamp present: '.($db->getSchemaBuilder()->hasColumn('users', 'email_verified_at') ? 'yes' : 'no').PHP_EOL;
    echo 'Reset tokens table present: '.(in_array('password_reset_tokens', $tables, true) ? 'yes' : 'no').PHP_EOL;
    foreach (['users', 'houses', 'invoices', 'payment_submissions', 'financial_reports'] as $table) {
        if (in_array($table, $tables, true)) {
            echo 'Rows '.$table.': '.$db->table($table)->count().PHP_EOL;
        }
    }
} catch (Throwable $exception) {
    echo 'Inspection failed: '.get_class($exception).' code '.$exception->getCode().'. No data changed.'.PHP_EOL;
    exit(1);
}

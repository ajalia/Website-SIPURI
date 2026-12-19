<?php

require dirname(__DIR__, 3).'/vendor/autoload.php';
$root = dirname(__DIR__, 3);
chdir($root);
$app = require $root.'/bootstrap/app.php';
$app->make(Illuminate\Contracts\Console\Kernel::class)->bootstrap();
use Illuminate\Support\Facades\Artisan;
use Illuminate\Support\Facades\DB;

$maintenanceStarted = false;
$failed = false;
try {
    if (! $app->environment('local')) {
        throw new RuntimeException('Local deployment only.');
    }
    $target = array_replace(config('database.connections.mariadb'), ['url' => null, 'database' => 'sipuri']);
    if (! in_array($target['host'], ['127.0.0.1', 'localhost'], true)) {
        throw new RuntimeException('Expected local SQL server.');
    }
    config(['database.connections.sipuri_target' => $target]);
    $db = DB::connection('sipuri_target');
    $pdo = $db->getPdo();
    if ($pdo->query('SELECT DATABASE()')->fetchColumn() !== 'sipuri') {
        throw new RuntimeException('Unexpected destination.');
    }
    $migration = '2026_12_13_000012_add_resident_email_recovery';
    $ran = $db->table('migrations')->pluck('migration')->all();
    $files = array_map(fn ($path) => basename($path, '.php'), glob($root.'/database/migrations/*.php'));
    if (array_values(array_diff($files, $ran)) !== [$migration]) {
        throw new RuntimeException('Pending migrations changed; inspect before deployment.');
    }
    if ($db->getSchemaBuilder()->hasColumn('users', 'email') || $db->getSchemaBuilder()->hasTable('password_reset_tokens')) {
        throw new RuntimeException('Unexpected email schema; do not overwrite.');
    }
    if (! $app->isDownForMaintenance()) {
        Artisan::call('down', ['--retry' => 10]);
        $maintenanceStarted = true;
    }

    $folder = $root.'/storage/app/private/database-backups/email-sql-'.now('Asia/Bangkok')->format('Ymd-His');
    if (! mkdir($folder, 0700, true) || ! copy($root.'/.env', $folder.'/.env.before')) {
        throw new RuntimeException('Cannot create private backup.');
    }
    $source = config('database.connections.sqlite.database');
    if (config('database.default') === 'sqlite' && is_string($source) && is_file($source)) {
        $sqlite = new PDO('sqlite:'.$source, null, null, [PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION]);
        $sqlite->exec('VACUUM INTO '.$sqlite->quote($folder.'/source-before.sqlite'));
    }
    $tables = $pdo->query('SHOW TABLES')->fetchAll(PDO::FETCH_COLUMN);
    $baseline = [];
    $fingerprint = static function (array $rows): array {
        $hashes = array_map(fn ($row) => hash('sha256', json_encode($row, JSON_THROW_ON_ERROR)), $rows);
        sort($hashes, SORT_STRING);

        return ['count' => count($hashes), 'sha256' => hash('sha256', implode('', $hashes))];
    };
    $quoteName = static fn ($name) => '`'.str_replace('`', '``', $name).'`';
    $file = fopen($folder.'/sipuri-before.sql', 'xb');
    if ($file === false) {
        throw new RuntimeException('Cannot open SQL backup.');
    }
    fwrite($file, "-- Restore only into a NEW EMPTY database. No DROP statements.\nSET NAMES utf8mb4;\nSET FOREIGN_KEY_CHECKS=0;\n");
    $pdo->exec('SET TRANSACTION ISOLATION LEVEL REPEATABLE READ');
    $pdo->beginTransaction();
    foreach ($tables as $table) {
        $name = $quoteName($table);
        $columns = $db->getSchemaBuilder()->getColumnListing($table);
        $rows = $pdo->query('SELECT '.implode(',', array_map($quoteName, $columns)).' FROM '.$name)->fetchAll(PDO::FETCH_ASSOC);
        $baseline[$table] = ['columns' => $columns, 'before' => $fingerprint($rows)];
        fwrite($file, $pdo->query('SHOW CREATE TABLE '.$name)->fetch(PDO::FETCH_NUM)[1].";\n");
        foreach ($rows as $row) {
            $values = array_map(fn ($value) => $value === null ? 'NULL' : $pdo->quote((string) $value), array_values($row));
            fwrite($file, 'INSERT INTO '.$name.' ('.implode(',', array_map($quoteName, array_keys($row))).') VALUES ('.implode(',', $values).");\n");
        }
    }
    $pdo->commit();
    fwrite($file, "SET FOREIGN_KEY_CHECKS=1;\n");
    fclose($file);
    file_put_contents($folder.'/before-hashes.json', json_encode($baseline, JSON_PRETTY_PRINT | JSON_THROW_ON_ERROR));

    if (Artisan::call('migrate', ['--database' => 'sipuri_target', '--path' => 'database/migrations/'.$migration.'.php']) !== 0) {
        throw new RuntimeException('Email migration failed.');
    }
    foreach ($baseline as $table => &$entry) {
        $rows = $pdo->query('SELECT '.implode(',', array_map($quoteName, $entry['columns'])).' FROM '.$quoteName($table))->fetchAll(PDO::FETCH_ASSOC);
        $entry['after'] = $fingerprint($rows);
        $entry['preserved'] = $table === 'migrations' || $entry['after'] === $entry['before'];
        if (! $entry['preserved']) {
            throw new RuntimeException('Original data changed; inspect backup and audit.');
        }
    }
    unset($entry);
    if ($db->table('password_reset_tokens')->count() !== 0
        || $db->table('users')->whereNotNull('email')->orWhereNotNull('email_verified_at')->exists()) {
        throw new RuntimeException('Unexpected email records.');
    }
    $engine = $pdo->query("SELECT ENGINE FROM information_schema.TABLES WHERE TABLE_SCHEMA='sipuri' AND TABLE_NAME='password_reset_tokens'")->fetchColumn();
    if ($engine !== 'InnoDB') {
        throw new RuntimeException('Expected InnoDB reset token storage.');
    }
    file_put_contents($folder.'/verification.json', json_encode(['original_data_preserved' => true, 'tables' => $baseline], JSON_PRETTY_PRINT | JSON_THROW_ON_ERROR));

    // Preserve credentials and every unrelated environment setting.
    $environment = file_get_contents($root.'/.env');
    foreach (['DB_CONNECTION' => 'mariadb', 'DB_DATABASE' => 'sipuri', 'DB_URL' => ''] as $key => $value) {
        $count = 0;
        $environment = preg_replace_callback('/^'.preg_quote($key, '/').'=.*$/m', fn () => $key.'='.$value, $environment, -1, $count);
        if (! $count) {
            $environment .= "\n".$key.'='.$value."\n";
        }
    }
    if (file_put_contents($root.'/.env', $environment, LOCK_EX) === false) {
        throw new RuntimeException('Cannot save SQL application connection.');
    }
    if (Artisan::call('config:clear') !== 0) {
        throw new RuntimeException('Cannot clear cached configuration.');
    }
    file_put_contents($root.'/storage/app/private/email-sql-backup-location.txt', $folder.PHP_EOL);
    echo "Migrasi email berhasil pada SQL sipuri.\nSeluruh nilai data asli tetap sama.\nKoneksi aplikasi diubah ke mariadb / sipuri.\n";
    echo 'Cadangan privat: '.str_replace($root.'/', '', $folder).PHP_EOL;
} catch (Throwable $exception) {
    if (isset($pdo) && $pdo->inTransaction()) {
        $pdo->rollBack();
    }
    echo 'STOP: '.get_class($exception).' code '.$exception->getCode().'. Periksa cadangan dan status migrasi; tidak ada data dihapus atau di-reset.'.PHP_EOL;
    $failed = true;
} finally {
    if ($maintenanceStarted) {
        Artisan::call('up');
    }
}
exit($failed ? 1 : 0);

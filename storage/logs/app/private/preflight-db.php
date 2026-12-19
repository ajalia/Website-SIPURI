<?php
require dirname(__DIR__, 3).'/vendor/autoload.php';
$root = dirname(__DIR__, 3);
$env = Dotenv\Dotenv::parse(file_get_contents($root.'/.env'));
$connection = $env['DB_CONNECTION'] ?? 'sqlite';
if ($connection !== 'sqlite' || !empty($env['DB_URL'])) { echo "STOP: koneksi sumber perlu diperiksa tanpa membocorkan konfigurasi.\n"; exit(1); }
$source = $env['DB_DATABASE'] ?? $root.'/database/database.sqlite';
if (!is_file($source)) { echo "STOP: file SQLite tidak ditemukan.\n"; exit(1); }
$backup = __DIR__.'/database-backups/'.date('Ymd-His');
mkdir($backup, 0700, true);
copy($root.'/.env', $backup.'/.env.backup');
copy($root.'/config/database.php', $backup.'/database-config.php.backup');
if (is_file($root.'/bootstrap/cache/config.php')) copy($root.'/bootstrap/cache/config.php', $backup.'/config-cache.php.backup');
$sqlite = new PDO('sqlite:'.$source, null, null, [PDO::ATTR_ERRMODE=>PDO::ERRMODE_EXCEPTION]);
$sqlite->exec('VACUUM INTO '.$sqlite->quote($backup.'/database.sqlite'));
echo 'Backup: '.$backup.PHP_EOL;
echo 'SQLite integrity: '.$sqlite->query('PRAGMA integrity_check')->fetchColumn().PHP_EOL;
$fk = $sqlite->query('PRAGMA foreign_key_check'); $bad = 0;
while ($fk->fetch(PDO::FETCH_ASSOC)) $bad++;
echo 'SQLite foreign key violations: '.$bad.PHP_EOL;
$tables = $sqlite->query("SELECT name FROM sqlite_master WHERE type='table' AND name NOT LIKE 'sqlite_%' ORDER BY name");
while ($table = $tables->fetch(PDO::FETCH_ASSOC)) {
    $name = $table['name'];
    echo 'Rows '.$name.': '.$sqlite->query('SELECT COUNT(*) FROM "'.str_replace('"','""',$name).'"')->fetchColumn().PHP_EOL;
}
try {
    $pdo = new PDO('mysql:host=127.0.0.1;port=3306;charset=utf8mb4', $env['DB_USERNAME'] ?? 'root', $env['DB_PASSWORD'] ?? '', [PDO::ATTR_ERRMODE=>PDO::ERRMODE_EXCEPTION, PDO::ATTR_TIMEOUT=>5]);
    echo 'Server: '.json_encode($pdo->query('SELECT VERSION() AS version, @@port AS port, @@default_storage_engine AS engine')->fetch(PDO::FETCH_ASSOC)).PHP_EOL;
    $stmt = $pdo->query("SELECT TABLE_NAME, ENGINE, TABLE_ROWS FROM information_schema.TABLES WHERE TABLE_SCHEMA='sipuri'");
    echo 'Existing sipuri tables: '.json_encode($stmt->fetchAll(PDO::FETCH_ASSOC)).PHP_EOL;
    echo 'Database exists: '.$pdo->query("SELECT COUNT(*) FROM information_schema.SCHEMATA WHERE SCHEMA_NAME='sipuri'")->fetchColumn().PHP_EOL;
} catch (Throwable $e) {
    echo 'Connection failed; code only: '.$e->getCode().'. Credentials or local access must be checked; no configuration changed.'.PHP_EOL;
    exit(2);
}

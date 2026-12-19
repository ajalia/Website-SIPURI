<?php

// Local, additive SQLite deployment with a consistent backup and original-row audit.
require dirname(__DIR__, 3).'/vendor/autoload.php';
$root = dirname(__DIR__, 3);
chdir($root);
$app = require $root.'/bootstrap/app.php';
$app->make(Illuminate\Contracts\Console\Kernel::class)->bootstrap();
$db = Illuminate\Support\Facades\DB::connection();
if (! $app->environment('local') || $db->getDriverName() !== 'sqlite') {
    throw new RuntimeException('Deployment ini hanya untuk database SQLite lokal.');
}
if (Illuminate\Support\Facades\Schema::hasColumn('users', 'email')) {
    throw new RuntimeException('Kolom email sudah ada. Periksa status migrasi sebelum menjalankan ulang.');
}
$folder = $root.'/storage/app/private/database-backups/email-'.now('Asia/Bangkok')->format('Ymd-His');
if (! mkdir($folder, 0700, true)) {
    throw new RuntimeException('Cadangan tidak dapat dibuat.');
}
$db->getPdo()->exec('VACUUM INTO '.$db->getPdo()->quote($folder.'/before.sqlite'));
$manifest = [];
$fingerprint = static function (string $table, array $columns) use ($db): array {
    $rows = $db->table($table)->select($columns)->get()->map(fn ($row) => hash('sha256', json_encode((array) $row, JSON_THROW_ON_ERROR)))->all();
    sort($rows);

    return ['count' => count($rows), 'sha256' => hash('sha256', implode('', $rows))];
};
foreach ($db->select("SELECT name FROM sqlite_master WHERE type='table' AND name NOT LIKE 'sqlite_%' AND name <> 'migrations' ORDER BY name") as $table) {
    $columns = $db->getSchemaBuilder()->getColumnListing($table->name);
    $manifest[$table->name] = ['columns' => $columns, 'before' => $fingerprint($table->name, $columns)];
}
file_put_contents($folder.'/original-table-hashes.json', json_encode($manifest, JSON_PRETTY_PRINT | JSON_THROW_ON_ERROR));
$result = Illuminate\Support\Facades\Artisan::call('migrate', ['--path' => 'database/migrations/2026_12_13_000012_add_resident_email_recovery.php']);
if ($result !== 0) {
    throw new RuntimeException('Migrasi gagal; cadangan telah tersedia.');
}
$unchanged = true;
foreach ($manifest as $table => &$entry) {
    $entry['after'] = $fingerprint($table, $entry['columns']);
    $entry['unchanged'] = $entry['before'] === $entry['after'];
    $unchanged = $unchanged && $entry['unchanged'];
}
unset($entry);
file_put_contents($folder.'/verification.json', json_encode(['unchanged' => $unchanged, 'tables' => $manifest], JSON_PRETTY_PRINT | JSON_THROW_ON_ERROR));
file_put_contents($root.'/storage/app/private/email-backup-location.txt', $folder.PHP_EOL);
echo 'Migration email diterapkan. Seluruh nilai tabel asli tetap sama: '.($unchanged ? 'YA' : 'PERLU DIPERIKSA').PHP_EOL;
echo 'Cadangan privat: '.str_replace($root.'/', '', $folder).PHP_EOL;
if (! $unchanged) {
    exit(1);
}

<?php $__env->startSection('title','Laporan Keuangan'); ?>
<?php $__env->startSection('page-title','Laporan Keuangan'); ?>
<?php echo $__env->make('cash.assets', array_diff_key(get_defined_vars(), ['__data' => 1, '__path' => 1]))->render(); ?>
<?php $__env->startSection('content'); ?>
<div class="cash-module"><h1>Laporan Keuangan Lingkungan</h1><p class="text-secondary mb-4">Lihat ringkasan pemasukan dan pengeluaran lingkungan berdasarkan periode.</p><?php echo $__env->make('cash.filters', array_diff_key(get_defined_vars(), ['__data' => 1, '__path' => 1]))->render(); ?>
<?php if(!$report): ?><section class="cash-card cash-empty"><?php if (isset($component)) { $__componentOriginal3fe03fbe6817e10837568769285deafc = $component; } ?>
<?php if (isset($attributes)) { $__attributesOriginal3fe03fbe6817e10837568769285deafc = $attributes; } ?>
<?php $component = Illuminate\View\AnonymousComponent::resolve(['view' => 'components.login-icon','data' => ['name' => 'calendar']] + (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag ? $attributes->all() : [])); ?>
<?php $component->withName('login-icon'); ?>
<?php if ($component->shouldRender()): ?>
<?php $__env->startComponent($component->resolveView(), $component->data()); ?>
<?php if (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag): ?>
<?php $attributes = $attributes->except(\Illuminate\View\AnonymousComponent::ignoredParameterNames()); ?>
<?php endif; ?>
<?php $component->withAttributes(['name' => 'calendar']); ?>
<?php echo $__env->renderComponent(); ?>
<?php endif; ?>
<?php if (isset($__attributesOriginal3fe03fbe6817e10837568769285deafc)): ?>
<?php $attributes = $__attributesOriginal3fe03fbe6817e10837568769285deafc; ?>
<?php unset($__attributesOriginal3fe03fbe6817e10837568769285deafc); ?>
<?php endif; ?>
<?php if (isset($__componentOriginal3fe03fbe6817e10837568769285deafc)): ?>
<?php $component = $__componentOriginal3fe03fbe6817e10837568769285deafc; ?>
<?php unset($__componentOriginal3fe03fbe6817e10837568769285deafc); ?>
<?php endif; ?><h2>Laporan periode ini belum tersedia</h2><p>Laporan ditampilkan setelah Bendahara menerbitkannya untuk Warga.</p></section><?php else: ?>
<section class="cash-card mb-4"><div class="cash-section-heading"><div><h2>Ringkasan Keuangan — <?php echo e($label); ?></h2><p>Diterbitkan <?php echo e($report->publisher?->role?->label()??'Pengurus'); ?> pada <?php echo e($report->published_at->timezone('Asia/Jakarta')->format('d/m/Y H:i')); ?> WIB · Versi <?php echo e($report->version); ?></p></div><span class="cash-publication">Laporan Terbit</span></div><?php echo $__env->make('cash.summary',['summary'=>$report->summary], array_diff_key(get_defined_vars(), ['__data' => 1, '__path' => 1]))->render(); ?></section>
<section class="cash-card cash-table-card"><div class="cash-section-heading"><div><h2>Pemasukan dan Pengeluaran</h2><p>Rincian transaksi yang telah dipublikasikan untuk <?php echo e($label); ?>.</p><p class="form-text">Pilih Simpan sebagai PDF pada dialog cetak.</p></div><a class="btn btn-light" href="<?php echo e(route('resident.reports.print',$filters)); ?>" target="_blank" rel="noopener">Cetak / Simpan PDF</a></div><?php echo $__env->make('cash.public-table',['publicRows'=>$report->public_rows,'summary'=>$report->summary], array_diff_key(get_defined_vars(), ['__data' => 1, '__path' => 1]))->render(); ?><p class="cash-table-caption">Menampilkan seluruh <?php echo e(count($report->public_rows)); ?> rincian terbit periode <?php echo e($label); ?>.</p></section>
<?php endif; ?></div>
<?php $__env->stopSection(); ?>

<?php echo $__env->make('layouts.finance', array_diff_key(get_defined_vars(), ['__data' => 1, '__path' => 1]))->render(); ?><?php /**PATH C:\Users\Risydha Lyna D.A\Downloads\new code SIPURI\sipuri\sipuri\resources\views/cash/resident.blade.php ENDPATH**/ ?>
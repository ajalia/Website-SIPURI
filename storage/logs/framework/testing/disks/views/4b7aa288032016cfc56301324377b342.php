<?php $__env->startSection('title','Tagihan Saya'); ?>
<?php $__env->startSection('page-title','Tagihan Saya'); ?>
<?php $__env->startSection('content'); ?>
<section class="rt-card finance-card mb-4"><span class="finance-eyebrow">PORTAL WARGA RESMI</span><h1>Tagihan Iuran Warga</h1><p>Periksa iuran bulanan dan status pembayaran rumah tangga Anda.</p><div class="finance-note"><strong>Informasi Layanan Terpadu</strong><p class="mb-0">Satu tagihan per rumah per periode, termasuk keamanan, kebersihan, dan layanan lingkungan lainnya.</p></div></section>
<?php if (isset($component)) { $__componentOriginaled8e5e37e404cf0dada046a15f5fab07 = $component; } ?>
<?php if (isset($attributes)) { $__attributesOriginaled8e5e37e404cf0dada046a15f5fab07 = $attributes; } ?>
<?php $component = Illuminate\View\AnonymousComponent::resolve(['view' => 'components.dues-summary','data' => ['summary' => $summary]] + (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag ? $attributes->all() : [])); ?>
<?php $component->withName('dues-summary'); ?>
<?php if ($component->shouldRender()): ?>
<?php $__env->startComponent($component->resolveView(), $component->data()); ?>
<?php if (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag): ?>
<?php $attributes = $attributes->except(\Illuminate\View\AnonymousComponent::ignoredParameterNames()); ?>
<?php endif; ?>
<?php $component->withAttributes(['summary' => \Illuminate\View\Compilers\BladeCompiler::sanitizeComponentAttribute($summary)]); ?>
<?php echo $__env->renderComponent(); ?>
<?php endif; ?>
<?php if (isset($__attributesOriginaled8e5e37e404cf0dada046a15f5fab07)): ?>
<?php $attributes = $__attributesOriginaled8e5e37e404cf0dada046a15f5fab07; ?>
<?php unset($__attributesOriginaled8e5e37e404cf0dada046a15f5fab07); ?>
<?php endif; ?>
<?php if (isset($__componentOriginaled8e5e37e404cf0dada046a15f5fab07)): ?>
<?php $component = $__componentOriginaled8e5e37e404cf0dada046a15f5fab07; ?>
<?php unset($__componentOriginaled8e5e37e404cf0dada046a15f5fab07); ?>
<?php endif; ?>
<?php echo $__env->make('billing.filters',['allMonths'=>true,'statusOptions'=>['all'=>'Semua Status','unpaid'=>'Belum Lunas','paid'=>'Lunas']], array_diff_key(get_defined_vars(), ['__data' => 1, '__path' => 1]))->render(); ?>
<?php echo $__env->make('billing.resident-table', array_diff_key(get_defined_vars(), ['__data' => 1, '__path' => 1]))->render(); ?>
<div class="finance-note mt-4">Bukti pembayaran diperiksa Bendahara. Unggahan bukti tidak otomatis melunasi tagihan.</div>
<?php $__env->stopSection(); ?>

<?php echo $__env->make('layouts.finance', array_diff_key(get_defined_vars(), ['__data' => 1, '__path' => 1]))->render(); ?><?php /**PATH C:\Users\Risydha Lyna D.A\Downloads\new code SIPURI\sipuri\sipuri\resources\views/billing/resident-invoices.blade.php ENDPATH**/ ?>
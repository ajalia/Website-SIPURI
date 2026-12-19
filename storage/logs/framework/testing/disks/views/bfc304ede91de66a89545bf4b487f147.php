<?php $__env->startSection('title','Beranda Warga'); ?>
<?php $__env->startSection('content'); ?>
<section class="finance-hero"><span>PORTAL WARGA RESMI · RW 07</span><h1>Selamat datang, <?php echo e(auth()->user()->name); ?></h1><p>Lihat tagihan dan status pembayaran iuran lingkungan Anda.</p></section>
<section class="rt-card finance-card mb-4"><h2><?php if (isset($component)) { $__componentOriginal3fe03fbe6817e10837568769285deafc = $component; } ?>
<?php if (isset($attributes)) { $__attributesOriginal3fe03fbe6817e10837568769285deafc = $attributes; } ?>
<?php $component = Illuminate\View\AnonymousComponent::resolve(['view' => 'components.login-icon','data' => ['name' => 'home']] + (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag ? $attributes->all() : [])); ?>
<?php $component->withName('login-icon'); ?>
<?php if ($component->shouldRender()): ?>
<?php $__env->startComponent($component->resolveView(), $component->data()); ?>
<?php if (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag): ?>
<?php $attributes = $attributes->except(\Illuminate\View\AnonymousComponent::ignoredParameterNames()); ?>
<?php endif; ?>
<?php $component->withAttributes(['name' => 'home']); ?>
<?php echo $__env->renderComponent(); ?>
<?php endif; ?>
<?php if (isset($__attributesOriginal3fe03fbe6817e10837568769285deafc)): ?>
<?php $attributes = $__attributesOriginal3fe03fbe6817e10837568769285deafc; ?>
<?php unset($__attributesOriginal3fe03fbe6817e10837568769285deafc); ?>
<?php endif; ?>
<?php if (isset($__componentOriginal3fe03fbe6817e10837568769285deafc)): ?>
<?php $component = $__componentOriginal3fe03fbe6817e10837568769285deafc; ?>
<?php unset($__componentOriginal3fe03fbe6817e10837568769285deafc); ?>
<?php endif; ?> Data Rumah Tangga Warga</h2><p class="text-secondary">Data hunian akun yang disetujui RT.</p><div class="row g-3"><div class="col-sm-6 col-xl-3"><div class="finance-tile"><small>Penanggung Jawab</small><strong><?php echo e(auth()->user()->name); ?></strong></div></div><div class="col-sm-6 col-xl-3"><div class="finance-tile"><small>Rukun Tetangga</small><strong><?php echo e(auth()->user()->rt?->label()); ?> · RW 07</strong></div></div><div class="col-sm-6 col-xl-3"><div class="finance-tile"><small>Alamat Hunian</small><strong><?php if (isset($component)) { $__componentOriginalb54113e223eae70690118fc217a27ef6 = $component; } ?>
<?php if (isset($attributes)) { $__attributesOriginalb54113e223eae70690118fc217a27ef6 = $attributes; } ?>
<?php $component = Illuminate\View\AnonymousComponent::resolve(['view' => 'components.house-address','data' => ['block' => auth()->user()->house?->block ?? auth()->user()->latestResidency?->block ?? auth()->user()->block,'number' => auth()->user()->house?->house_number ?? auth()->user()->latestResidency?->house_number ?? auth()->user()->house_number]] + (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag ? $attributes->all() : [])); ?>
<?php $component->withName('house-address'); ?>
<?php if ($component->shouldRender()): ?>
<?php $__env->startComponent($component->resolveView(), $component->data()); ?>
<?php if (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag): ?>
<?php $attributes = $attributes->except(\Illuminate\View\AnonymousComponent::ignoredParameterNames()); ?>
<?php endif; ?>
<?php $component->withAttributes(['block' => \Illuminate\View\Compilers\BladeCompiler::sanitizeComponentAttribute(auth()->user()->house?->block ?? auth()->user()->latestResidency?->block ?? auth()->user()->block),'number' => \Illuminate\View\Compilers\BladeCompiler::sanitizeComponentAttribute(auth()->user()->house?->house_number ?? auth()->user()->latestResidency?->house_number ?? auth()->user()->house_number)]); ?>
<?php echo $__env->renderComponent(); ?>
<?php endif; ?>
<?php if (isset($__attributesOriginalb54113e223eae70690118fc217a27ef6)): ?>
<?php $attributes = $__attributesOriginalb54113e223eae70690118fc217a27ef6; ?>
<?php unset($__attributesOriginalb54113e223eae70690118fc217a27ef6); ?>
<?php endif; ?>
<?php if (isset($__componentOriginalb54113e223eae70690118fc217a27ef6)): ?>
<?php $component = $__componentOriginalb54113e223eae70690118fc217a27ef6; ?>
<?php unset($__componentOriginalb54113e223eae70690118fc217a27ef6); ?>
<?php endif; ?></strong></div></div><div class="col-sm-6 col-xl-3"><div class="finance-tile"><small>Status Tinggal</small><strong><?php echo e(auth()->user()->latestResidency?->moved_at?'Sudah Pindah':'Disetujui RT'); ?></strong></div></div></div></section>
<?php echo $__env->make('billing.filters',['allMonths'=>true], array_diff_key(get_defined_vars(), ['__data' => 1, '__path' => 1]))->render(); ?>
<?php if (isset($component)) { $__componentOriginaled8e5e37e404cf0dada046a15f5fab07 = $component; } ?>
<?php if (isset($attributes)) { $__attributesOriginaled8e5e37e404cf0dada046a15f5fab07 = $attributes; } ?>
<?php $component = Illuminate\View\AnonymousComponent::resolve(['view' => 'components.dues-summary','data' => ['summary' => $summary,'layout' => 'statement']] + (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag ? $attributes->all() : [])); ?>
<?php $component->withName('dues-summary'); ?>
<?php if ($component->shouldRender()): ?>
<?php $__env->startComponent($component->resolveView(), $component->data()); ?>
<?php if (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag): ?>
<?php $attributes = $attributes->except(\Illuminate\View\AnonymousComponent::ignoredParameterNames()); ?>
<?php endif; ?>
<?php $component->withAttributes(['summary' => \Illuminate\View\Compilers\BladeCompiler::sanitizeComponentAttribute($summary),'layout' => 'statement']); ?>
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

<div class="rt-section-heading"><h2>Tagihan Saya</h2><a href="<?php echo e(route('resident.invoices.index')); ?>">Lihat Semua Tagihan →</a></div>
<?php echo $__env->make('billing.resident-table', array_diff_key(get_defined_vars(), ['__data' => 1, '__path' => 1]))->render(); ?>
<section class="rt-card finance-card mt-4"><h2>Laporan Keuangan Lingkungan</h2><p>Baca laporan keuangan lingkungan yang telah diterbitkan pengurus.</p><a class="btn btn-light" href="<?php echo e(route('resident.reports')); ?>">Laporan Keuangan</a></section>
<?php $__env->stopSection(); ?>

<?php echo $__env->make('layouts.finance', array_diff_key(get_defined_vars(), ['__data' => 1, '__path' => 1]))->render(); ?><?php /**PATH C:\Users\Risydha Lyna D.A\Downloads\new code SIPURI\sipuri\sipuri\resources\views/billing/resident-dashboard.blade.php ENDPATH**/ ?>
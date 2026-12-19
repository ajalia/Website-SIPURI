<?php $__env->startPush('styles'); ?><link rel="stylesheet" href="<?php echo e(asset('assets/rt.css')); ?>"><link rel="stylesheet" href="<?php echo e(asset('assets/finance.css')); ?>?v=<?php echo e(filemtime(public_path('assets/finance.css'))); ?>"><?php $__env->stopPush(); ?>
<?php
 $viewer=auth()->user();$treasurer=$viewer->role===\App\Enums\Role::Treasurer;
 $menus=$treasurer?[
 ['treasurer.dashboard','Beranda Bendahara','home',['treasurer.dashboard']],
 ['treasurer.invoices.index','Tagihan Iuran','receipt',['treasurer.invoices.*','treasurer.periods.*','treasurer.account*']],
 ['treasurer.payments.index','Verifikasi Pembayaran','shield',['treasurer.payments.*']],
 ['treasurer.reports','Kas & Laporan Keuangan','wallet',['treasurer.reports*']],
 ]:[
 ['resident.dashboard','Beranda Warga','home',['resident.dashboard']],
 ['resident.invoices.index','Tagihan Saya','receipt',['resident.invoices.*','resident.payments.*']],
 ['resident.reports','Laporan Keuangan','wallet',['resident.reports*']],
 ];
 $home=$treasurer?'treasurer.dashboard':'resident.dashboard';
?>
<?php $__env->startSection('shell'); ?>
<div class="sipuri-portal rt-shell finance-shell <?php echo e($treasurer?'treasurer-shell':'resident-shell'); ?>">
 <aside class="rt-sidebar offcanvas-md offcanvas-start" tabindex="-1" id="financeMenu" aria-label="Menu <?php echo e($treasurer?'Bendahara':'Warga'); ?>"><div class="rt-brand-row"><?php if (isset($component)) { $__componentOriginal6328f0deb07a8bef5ad2cd5691beb925 = $component; } ?>
<?php if (isset($attributes)) { $__attributesOriginal6328f0deb07a8bef5ad2cd5691beb925 = $attributes; } ?>
<?php $component = Illuminate\View\AnonymousComponent::resolve(['view' => 'components.brand','data' => []] + (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag ? $attributes->all() : [])); ?>
<?php $component->withName('brand'); ?>
<?php if ($component->shouldRender()): ?>
<?php $__env->startComponent($component->resolveView(), $component->data()); ?>
<?php if (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag): ?>
<?php $attributes = $attributes->except(\Illuminate\View\AnonymousComponent::ignoredParameterNames()); ?>
<?php endif; ?>
<?php $component->withAttributes([]); ?>
<?php echo $__env->renderComponent(); ?>
<?php endif; ?>
<?php if (isset($__attributesOriginal6328f0deb07a8bef5ad2cd5691beb925)): ?>
<?php $attributes = $__attributesOriginal6328f0deb07a8bef5ad2cd5691beb925; ?>
<?php unset($__attributesOriginal6328f0deb07a8bef5ad2cd5691beb925); ?>
<?php endif; ?>
<?php if (isset($__componentOriginal6328f0deb07a8bef5ad2cd5691beb925)): ?>
<?php $component = $__componentOriginal6328f0deb07a8bef5ad2cd5691beb925; ?>
<?php unset($__componentOriginal6328f0deb07a8bef5ad2cd5691beb925); ?>
<?php endif; ?><button class="btn-close d-md-none" type="button" data-bs-dismiss="offcanvas" data-bs-target="#financeMenu" aria-label="Tutup menu"></button></div>
 <nav class="rt-navigation" aria-label="Menu utama"><?php $__currentLoopData = $menus; $__env->addLoop($__currentLoopData); foreach($__currentLoopData as [$route,$label,$icon,$patterns]): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); ?><a class="rt-nav-link <?php echo e(request()->routeIs(...$patterns)?'active':''); ?>" href="<?php echo e(route($route)); ?>" <?php if(request()->routeIs(...$patterns)): ?> aria-current="page" <?php endif; ?>><?php if (isset($component)) { $__componentOriginal3fe03fbe6817e10837568769285deafc = $component; } ?>
<?php if (isset($attributes)) { $__attributesOriginal3fe03fbe6817e10837568769285deafc = $attributes; } ?>
<?php $component = Illuminate\View\AnonymousComponent::resolve(['view' => 'components.login-icon','data' => ['name' => $icon]] + (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag ? $attributes->all() : [])); ?>
<?php $component->withName('login-icon'); ?>
<?php if ($component->shouldRender()): ?>
<?php $__env->startComponent($component->resolveView(), $component->data()); ?>
<?php if (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag): ?>
<?php $attributes = $attributes->except(\Illuminate\View\AnonymousComponent::ignoredParameterNames()); ?>
<?php endif; ?>
<?php $component->withAttributes(['name' => \Illuminate\View\Compilers\BladeCompiler::sanitizeComponentAttribute($icon)]); ?>
<?php echo $__env->renderComponent(); ?>
<?php endif; ?>
<?php if (isset($__attributesOriginal3fe03fbe6817e10837568769285deafc)): ?>
<?php $attributes = $__attributesOriginal3fe03fbe6817e10837568769285deafc; ?>
<?php unset($__attributesOriginal3fe03fbe6817e10837568769285deafc); ?>
<?php endif; ?>
<?php if (isset($__componentOriginal3fe03fbe6817e10837568769285deafc)): ?>
<?php $component = $__componentOriginal3fe03fbe6817e10837568769285deafc; ?>
<?php unset($__componentOriginal3fe03fbe6817e10837568769285deafc); ?>
<?php endif; ?><span><?php echo e($label); ?></span></a><?php endforeach; $__env->popLoop(); $loop = $__env->getLastLoop(); ?></nav>
 <form class="rt-logout" data-logout-trigger-form action="<?php echo e(route('logout')); ?>" method="post"><?php echo csrf_field(); ?><button class="btn" type="submit"><?php if (isset($component)) { $__componentOriginal3fe03fbe6817e10837568769285deafc = $component; } ?>
<?php if (isset($attributes)) { $__attributesOriginal3fe03fbe6817e10837568769285deafc = $attributes; } ?>
<?php $component = Illuminate\View\AnonymousComponent::resolve(['view' => 'components.login-icon','data' => ['name' => 'logout']] + (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag ? $attributes->all() : [])); ?>
<?php $component->withName('login-icon'); ?>
<?php if ($component->shouldRender()): ?>
<?php $__env->startComponent($component->resolveView(), $component->data()); ?>
<?php if (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag): ?>
<?php $attributes = $attributes->except(\Illuminate\View\AnonymousComponent::ignoredParameterNames()); ?>
<?php endif; ?>
<?php $component->withAttributes(['name' => 'logout']); ?>
<?php echo $__env->renderComponent(); ?>
<?php endif; ?>
<?php if (isset($__attributesOriginal3fe03fbe6817e10837568769285deafc)): ?>
<?php $attributes = $__attributesOriginal3fe03fbe6817e10837568769285deafc; ?>
<?php unset($__attributesOriginal3fe03fbe6817e10837568769285deafc); ?>
<?php endif; ?>
<?php if (isset($__componentOriginal3fe03fbe6817e10837568769285deafc)): ?>
<?php $component = $__componentOriginal3fe03fbe6817e10837568769285deafc; ?>
<?php unset($__componentOriginal3fe03fbe6817e10837568769285deafc); ?>
<?php endif; ?> Keluar</button></form></aside>
 <div class="rt-body"><header class="rt-header"><div class="d-flex align-items-center gap-3"><button class="btn d-md-none" type="button" data-bs-toggle="offcanvas" data-bs-target="#financeMenu" aria-controls="financeMenu"><?php if (isset($component)) { $__componentOriginal3fe03fbe6817e10837568769285deafc = $component; } ?>
<?php if (isset($attributes)) { $__attributesOriginal3fe03fbe6817e10837568769285deafc = $attributes; } ?>
<?php $component = Illuminate\View\AnonymousComponent::resolve(['view' => 'components.login-icon','data' => ['name' => 'menu']] + (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag ? $attributes->all() : [])); ?>
<?php $component->withName('login-icon'); ?>
<?php if ($component->shouldRender()): ?>
<?php $__env->startComponent($component->resolveView(), $component->data()); ?>
<?php if (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag): ?>
<?php $attributes = $attributes->except(\Illuminate\View\AnonymousComponent::ignoredParameterNames()); ?>
<?php endif; ?>
<?php $component->withAttributes(['name' => 'menu']); ?>
<?php echo $__env->renderComponent(); ?>
<?php endif; ?>
<?php if (isset($__attributesOriginal3fe03fbe6817e10837568769285deafc)): ?>
<?php $attributes = $__attributesOriginal3fe03fbe6817e10837568769285deafc; ?>
<?php unset($__attributesOriginal3fe03fbe6817e10837568769285deafc); ?>
<?php endif; ?>
<?php if (isset($__componentOriginal3fe03fbe6817e10837568769285deafc)): ?>
<?php $component = $__componentOriginal3fe03fbe6817e10837568769285deafc; ?>
<?php unset($__componentOriginal3fe03fbe6817e10837568769285deafc); ?>
<?php endif; ?> Menu</button><span class="rt-page-title"><?php echo $__env->yieldContent('page-title',$treasurer?'Beranda Bendahara':'Beranda Warga'); ?></span></div><div class="rt-account"><span><?php if($treasurer): ?>Bendahara · RW 07 <?php else: ?><span class="finance-account-text"><strong><?php echo e($viewer->name); ?></strong><small><?php if (isset($component)) { $__componentOriginalb54113e223eae70690118fc217a27ef6 = $component; } ?>
<?php if (isset($attributes)) { $__attributesOriginalb54113e223eae70690118fc217a27ef6 = $attributes; } ?>
<?php $component = Illuminate\View\AnonymousComponent::resolve(['view' => 'components.house-address','data' => ['block' => $viewer->house?->block ?? $viewer->latestResidency?->block ?? $viewer->block,'number' => $viewer->house?->house_number ?? $viewer->latestResidency?->house_number ?? $viewer->house_number]] + (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag ? $attributes->all() : [])); ?>
<?php $component->withName('house-address'); ?>
<?php if ($component->shouldRender()): ?>
<?php $__env->startComponent($component->resolveView(), $component->data()); ?>
<?php if (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag): ?>
<?php $attributes = $attributes->except(\Illuminate\View\AnonymousComponent::ignoredParameterNames()); ?>
<?php endif; ?>
<?php $component->withAttributes(['block' => \Illuminate\View\Compilers\BladeCompiler::sanitizeComponentAttribute($viewer->house?->block ?? $viewer->latestResidency?->block ?? $viewer->block),'number' => \Illuminate\View\Compilers\BladeCompiler::sanitizeComponentAttribute($viewer->house?->house_number ?? $viewer->latestResidency?->house_number ?? $viewer->house_number)]); ?>
<?php echo $__env->renderComponent(); ?>
<?php endif; ?>
<?php if (isset($__attributesOriginalb54113e223eae70690118fc217a27ef6)): ?>
<?php $attributes = $__attributesOriginalb54113e223eae70690118fc217a27ef6; ?>
<?php unset($__attributesOriginalb54113e223eae70690118fc217a27ef6); ?>
<?php endif; ?>
<?php if (isset($__componentOriginalb54113e223eae70690118fc217a27ef6)): ?>
<?php $component = $__componentOriginalb54113e223eae70690118fc217a27ef6; ?>
<?php unset($__componentOriginalb54113e223eae70690118fc217a27ef6); ?>
<?php endif; ?>, <?php echo e($viewer->rt?->label()); ?> · RW 07</small></span><?php endif; ?></span><?php if (isset($component)) { $__componentOriginal85c4e596d08293781c2783c1882283a0 = $component; } ?>
<?php if (isset($attributes)) { $__attributesOriginal85c4e596d08293781c2783c1882283a0 = $attributes; } ?>
<?php $component = Illuminate\View\AnonymousComponent::resolve(['view' => 'components.account-menu','data' => []] + (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag ? $attributes->all() : [])); ?>
<?php $component->withName('account-menu'); ?>
<?php if ($component->shouldRender()): ?>
<?php $__env->startComponent($component->resolveView(), $component->data()); ?>
<?php if (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag): ?>
<?php $attributes = $attributes->except(\Illuminate\View\AnonymousComponent::ignoredParameterNames()); ?>
<?php endif; ?>
<?php $component->withAttributes([]); ?>
<?php echo $__env->renderComponent(); ?>
<?php endif; ?>
<?php if (isset($__attributesOriginal85c4e596d08293781c2783c1882283a0)): ?>
<?php $attributes = $__attributesOriginal85c4e596d08293781c2783c1882283a0; ?>
<?php unset($__attributesOriginal85c4e596d08293781c2783c1882283a0); ?>
<?php endif; ?>
<?php if (isset($__componentOriginal85c4e596d08293781c2783c1882283a0)): ?>
<?php $component = $__componentOriginal85c4e596d08293781c2783c1882283a0; ?>
<?php unset($__componentOriginal85c4e596d08293781c2783c1882283a0); ?>
<?php endif; ?></div></header><main id="main" class="rt-main"><?php echo $__env->make('partials.messages', array_diff_key(get_defined_vars(), ['__data' => 1, '__path' => 1]))->render(); ?> <?php echo $__env->yieldContent('content'); ?></main></div>
</div>
<?php $__env->stopSection(); ?>
<?php $__env->startPush('scripts'); ?><script src="<?php echo e(asset('assets/rt.js')); ?>" defer></script><?php $__env->stopPush(); ?>

<?php echo $__env->make('layouts.base', array_diff_key(get_defined_vars(), ['__data' => 1, '__path' => 1]))->render(); ?><?php /**PATH C:\Users\Risydha Lyna D.A\Downloads\new code SIPURI\sipuri\sipuri\resources\views/layouts/finance.blade.php ENDPATH**/ ?>
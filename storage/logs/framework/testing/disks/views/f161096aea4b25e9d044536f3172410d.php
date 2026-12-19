<?php $__env->startSection('title','Beranda Admin'); ?>
<?php $__env->startSection('page-title','Beranda Admin'); ?>
<?php echo $__env->make('admin.staff-assets', array_diff_key(get_defined_vars(), ['__data' => 1, '__path' => 1]))->render(); ?>
<?php $__env->startSection('content'); ?>
<div class="staff-module"><h1>Selamat datang, Admin</h1><p class="staff-description">Kelola akun pengurus, konten publik, pemulihan akun Warga SIPURI.</p>
<div class="row g-4 mt-1"><?php $__currentLoopData = [
 ['people','Kelola Akun','Kelola akun Pengurus RT dan Bendahara.','admin.accounts','Buka Kelola Akun'],
 ['building','Konten Publik','Perbarui banner, profil kawasan, fasilitas, pengurus lingkungan, dan kuliner.','admin.content.index','Buka Konten Publik'],
 ['reset','Pemulihan Akun Warga','Pulihkan akses akun Warga setelah identitas pemilik dikonfirmasi.','admin.resident-recovery','Buka Pemulihan Warga']
]; $__env->addLoop($__currentLoopData); foreach($__currentLoopData as [$icon,$title,$description,$route,$button]): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); ?><div class="col-md-6 col-xl-4"><section class="staff-card staff-action-card"><div><span class="staff-action-icon"><?php if (isset($component)) { $__componentOriginal3fe03fbe6817e10837568769285deafc = $component; } ?>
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
<?php endif; ?></span><h2><?php echo e($title); ?></h2><p><?php echo e($description); ?></p></div><a class="btn btn-primary" href="<?php echo e(route($route)); ?>"><?php echo e($button); ?> <span aria-hidden="true">→</span></a></section></div><?php endforeach; $__env->popLoop(); $loop = $__env->getLastLoop(); ?></div></div>
<?php $__env->stopSection(); ?>

<?php echo $__env->make('layouts.portal', array_diff_key(get_defined_vars(), ['__data' => 1, '__path' => 1]))->render(); ?><?php /**PATH C:\Users\Risydha Lyna D.A\Downloads\new code SIPURI\sipuri\sipuri\resources\views/admin/dashboard.blade.php ENDPATH**/ ?>
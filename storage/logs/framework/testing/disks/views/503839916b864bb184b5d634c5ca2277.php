<?php $__env->startPush('styles'); ?>
<link rel="stylesheet" href="<?php echo e(asset('assets/login.css')); ?>">
<link rel="stylesheet" href="<?php echo e(asset('assets/stitch.css')); ?>">
<?php $__env->stopPush(); ?>
<?php $__env->startSection('shell'); ?>
<div class="login-page stitch-page <?php echo $__env->yieldContent('page-class'); ?>">
    <?php echo $__env->make('partials.public-header', array_diff_key(get_defined_vars(), ['__data' => 1, '__path' => 1]))->render(); ?>
    <main id="main" class="login-main"><div class="stitch-container <?php echo $__env->yieldContent('card-width'); ?>"><?php echo $__env->yieldContent('content'); ?></div></main>
    <?php echo $__env->make('partials.public-footer', array_diff_key(get_defined_vars(), ['__data' => 1, '__path' => 1]))->render(); ?>
</div>
<?php $__env->stopSection(); ?>

<?php echo $__env->make('layouts.base', array_diff_key(get_defined_vars(), ['__data' => 1, '__path' => 1]))->render(); ?><?php /**PATH C:\Users\Risydha Lyna D.A\Downloads\new code SIPURI\sipuri\sipuri\resources\views/layouts/auth.blade.php ENDPATH**/ ?>
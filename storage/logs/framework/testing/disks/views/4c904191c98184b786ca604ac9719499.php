<!doctype html>
<html lang="id"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1"><meta name="csrf-token" content="<?php echo e(csrf_token()); ?>"><title><?php echo $__env->yieldContent('title', 'SIPURI'); ?> · SIPURI</title><link rel="stylesheet" href="<?php echo e(asset('assets/vendor/bootstrap.min.css')); ?>"><link rel="stylesheet" href="<?php echo e(asset('assets/sipuri.css')); ?>"><link rel="stylesheet" href="<?php echo e(asset('assets/security.css')); ?>"><?php echo $__env->yieldPushContent('styles'); ?><link rel="stylesheet" href="<?php echo e(asset('assets/portal-common.css')); ?>?v=<?php echo e(filemtime(public_path('assets/portal-common.css'))); ?>"><link rel="stylesheet" href="<?php echo e(asset('assets/brand.css')); ?>?v=<?php echo e(filemtime(public_path('assets/brand.css'))); ?>"><link rel="stylesheet" href="<?php echo e(asset('assets/chat.css')); ?>?v=<?php echo e(filemtime(public_path('assets/chat.css'))); ?>"></head><body><a class="skip-link" href="#main">Langsung ke isi</a><?php echo $__env->yieldContent('shell'); ?><?php if (isset($component)) { $__componentOriginale2c4cac9a1edf521bb76e0ab5c886ac1 = $component; } ?>
<?php if (isset($attributes)) { $__attributesOriginale2c4cac9a1edf521bb76e0ab5c886ac1 = $attributes; } ?>
<?php $component = Illuminate\View\AnonymousComponent::resolve(['view' => 'components.chat-bubble','data' => []] + (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag ? $attributes->all() : [])); ?>
<?php $component->withName('chat-bubble'); ?>
<?php if ($component->shouldRender()): ?>
<?php $__env->startComponent($component->resolveView(), $component->data()); ?>
<?php if (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag): ?>
<?php $attributes = $attributes->except(\Illuminate\View\AnonymousComponent::ignoredParameterNames()); ?>
<?php endif; ?>
<?php $component->withAttributes([]); ?>
<?php echo $__env->renderComponent(); ?>
<?php endif; ?>
<?php if (isset($__attributesOriginale2c4cac9a1edf521bb76e0ab5c886ac1)): ?>
<?php $attributes = $__attributesOriginale2c4cac9a1edf521bb76e0ab5c886ac1; ?>
<?php unset($__attributesOriginale2c4cac9a1edf521bb76e0ab5c886ac1); ?>
<?php endif; ?>
<?php if (isset($__componentOriginale2c4cac9a1edf521bb76e0ab5c886ac1)): ?>
<?php $component = $__componentOriginale2c4cac9a1edf521bb76e0ab5c886ac1; ?>
<?php unset($__componentOriginale2c4cac9a1edf521bb76e0ab5c886ac1); ?>
<?php endif; ?><?php if(auth()->guard()->check()): ?><?php if (isset($component)) { $__componentOriginal83340feff6d97b732118289e3a5a928b = $component; } ?>
<?php if (isset($attributes)) { $__attributesOriginal83340feff6d97b732118289e3a5a928b = $attributes; } ?>
<?php $component = Illuminate\View\AnonymousComponent::resolve(['view' => 'components.logout-modal','data' => []] + (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag ? $attributes->all() : [])); ?>
<?php $component->withName('logout-modal'); ?>
<?php if ($component->shouldRender()): ?>
<?php $__env->startComponent($component->resolveView(), $component->data()); ?>
<?php if (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag): ?>
<?php $attributes = $attributes->except(\Illuminate\View\AnonymousComponent::ignoredParameterNames()); ?>
<?php endif; ?>
<?php $component->withAttributes([]); ?>
<?php echo $__env->renderComponent(); ?>
<?php endif; ?>
<?php if (isset($__attributesOriginal83340feff6d97b732118289e3a5a928b)): ?>
<?php $attributes = $__attributesOriginal83340feff6d97b732118289e3a5a928b; ?>
<?php unset($__attributesOriginal83340feff6d97b732118289e3a5a928b); ?>
<?php endif; ?>
<?php if (isset($__componentOriginal83340feff6d97b732118289e3a5a928b)): ?>
<?php $component = $__componentOriginal83340feff6d97b732118289e3a5a928b; ?>
<?php unset($__componentOriginal83340feff6d97b732118289e3a5a928b); ?>
<?php endif; ?><?php endif; ?><script src="<?php echo e(asset('assets/vendor/bootstrap.bundle.min.js')); ?>" defer></script><script src="<?php echo e(asset('assets/sipuri.js')); ?>" defer></script><script src="<?php echo e(asset('assets/security.js')); ?>" defer></script><?php echo $__env->yieldPushContent('scripts'); ?></body></html>
<?php /**PATH C:\Users\Risydha Lyna D.A\Downloads\new code SIPURI\sipuri\sipuri\resources\views/layouts/base.blade.php ENDPATH**/ ?>
<div class="row g-3 cash-summary mb-4"><?php $__currentLoopData = ['opening'=>['Saldo Awal','clock'],'income'=>['Total Pemasukan','login'],'expense'=>['Total Pengeluaran','logout'],'closing'=>['Saldo Akhir','wallet']]; $__env->addLoop($__currentLoopData); foreach($__currentLoopData as $key=>[$text,$icon]): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); ?><div class="col-sm-6 col-xl-3"><section class="cash-card cash-summary-<?php echo e($key); ?>"><h2><?php echo e($text); ?><?php if (isset($component)) { $__componentOriginal3fe03fbe6817e10837568769285deafc = $component; } ?>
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
<?php endif; ?></h2><strong><?php echo e(($available??true)?\App\Support\Dues::money($summary[$key]):'—'); ?></strong></section></div><?php endforeach; $__env->popLoop(); $loop = $__env->getLastLoop(); ?></div>
<?php /**PATH C:\Users\Risydha Lyna D.A\Downloads\new code SIPURI\sipuri\sipuri\resources\views/cash/summary.blade.php ENDPATH**/ ?>
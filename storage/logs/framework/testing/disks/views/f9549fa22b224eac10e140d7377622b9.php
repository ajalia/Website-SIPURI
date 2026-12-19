<?php $__env->startSection('title','Kelola Konten Publik'); ?>
<?php $__env->startSection('page-title','Konten Publik'); ?>
<?php echo $__env->make('content.assets', array_diff_key(get_defined_vars(), ['__data' => 1, '__path' => 1]))->render(); ?>
<?php $__env->startSection('content'); ?>
<div class="staff-module content-module"><h1>Kelola Konten Publik</h1><p class="staff-description">Perbarui informasi yang ditampilkan pada beranda publik SIPURI.</p><section class="staff-card content-table-card"><table class="table content-table mb-0"><thead><tr><th>Bagian</th><th>Keterangan</th><th class="content-actions-column">Aksi</th></tr></thead><tbody><?php $__currentLoopData = \App\Models\PublicContent::SECTIONS; $__env->addLoop($__currentLoopData); foreach($__currentLoopData as $key=>[$name,$short,$description]): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); ?><tr><td data-label="Bagian"><strong><?php echo e($name); ?></strong></td><td data-label="Keterangan"><?php echo e($description); ?></td><td data-label="Aksi"><a class="btn btn-light" href="<?php echo e(route('admin.content.list',['section'=>$key])); ?>"><?php if (isset($component)) { $__componentOriginal3fe03fbe6817e10837568769285deafc = $component; } ?>
<?php if (isset($attributes)) { $__attributesOriginal3fe03fbe6817e10837568769285deafc = $attributes; } ?>
<?php $component = Illuminate\View\AnonymousComponent::resolve(['view' => 'components.login-icon','data' => ['name' => \App\Models\PublicContent::singleton($key)?'edit':'building']] + (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag ? $attributes->all() : [])); ?>
<?php $component->withName('login-icon'); ?>
<?php if ($component->shouldRender()): ?>
<?php $__env->startComponent($component->resolveView(), $component->data()); ?>
<?php if (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag): ?>
<?php $attributes = $attributes->except(\Illuminate\View\AnonymousComponent::ignoredParameterNames()); ?>
<?php endif; ?>
<?php $component->withAttributes(['name' => \Illuminate\View\Compilers\BladeCompiler::sanitizeComponentAttribute(\App\Models\PublicContent::singleton($key)?'edit':'building')]); ?>
<?php echo $__env->renderComponent(); ?>
<?php endif; ?>
<?php if (isset($__attributesOriginal3fe03fbe6817e10837568769285deafc)): ?>
<?php $attributes = $__attributesOriginal3fe03fbe6817e10837568769285deafc; ?>
<?php unset($__attributesOriginal3fe03fbe6817e10837568769285deafc); ?>
<?php endif; ?>
<?php if (isset($__componentOriginal3fe03fbe6817e10837568769285deafc)): ?>
<?php $component = $__componentOriginal3fe03fbe6817e10837568769285deafc; ?>
<?php unset($__componentOriginal3fe03fbe6817e10837568769285deafc); ?>
<?php endif; ?> <?php echo e(\App\Models\PublicContent::singleton($key)?'Edit':'Kelola'); ?></a></td></tr><?php endforeach; $__env->popLoop(); $loop = $__env->getLastLoop(); ?></tbody></table></section><a class="btn btn-light mt-4" href="<?php echo e(route('home')); ?>" target="_blank" rel="noopener">Lihat Beranda Publik</a>
<?php if(($mode??'')==='edit'): ?><?php echo $__env->make('content.form', array_diff_key(get_defined_vars(), ['__data' => 1, '__path' => 1]))->render(); ?><?php endif; ?></div>
<?php $__env->stopSection(); ?>

<?php echo $__env->make('layouts.portal', array_diff_key(get_defined_vars(), ['__data' => 1, '__path' => 1]))->render(); ?><?php /**PATH C:\Users\Risydha Lyna D.A\Downloads\new code SIPURI\sipuri\sipuri\resources\views/content/overview.blade.php ENDPATH**/ ?>
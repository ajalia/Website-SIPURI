<?php $__env->startSection('title','Foto Menu Usaha'); ?>
<?php $__env->startSection('content'); ?><a href="<?php echo e(route('admin.content.edit',['section'=>'kuliner','content'=>$content])); ?>">Kembali ke usaha</a><h1 class="mt-3">Foto menu <?php echo e($content->name); ?></h1><?php if (isset($component)) { $__componentOriginalfef1db476c5f057e11245371b0abe955 = $component; } ?>
<?php if (isset($attributes)) { $__attributesOriginalfef1db476c5f057e11245371b0abe955 = $attributes; } ?>
<?php $component = Illuminate\View\AnonymousComponent::resolve(['view' => 'components.rt-errors','data' => []] + (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag ? $attributes->all() : [])); ?>
<?php $component->withName('rt-errors'); ?>
<?php if ($component->shouldRender()): ?>
<?php $__env->startComponent($component->resolveView(), $component->data()); ?>
<?php if (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag): ?>
<?php $attributes = $attributes->except(\Illuminate\View\AnonymousComponent::ignoredParameterNames()); ?>
<?php endif; ?>
<?php $component->withAttributes([]); ?>
<?php echo $__env->renderComponent(); ?>
<?php endif; ?>
<?php if (isset($__attributesOriginalfef1db476c5f057e11245371b0abe955)): ?>
<?php $attributes = $__attributesOriginalfef1db476c5f057e11245371b0abe955; ?>
<?php unset($__attributesOriginalfef1db476c5f057e11245371b0abe955); ?>
<?php endif; ?>
<?php if (isset($__componentOriginalfef1db476c5f057e11245371b0abe955)): ?>
<?php $component = $__componentOriginalfef1db476c5f057e11245371b0abe955; ?>
<?php unset($__componentOriginalfef1db476c5f057e11245371b0abe955); ?>
<?php endif; ?><?php if(session('success')): ?><div class="alert alert-success"><?php echo e(session('success')); ?></div><?php endif; ?><p>Unggah foto daftar makanan dan harga. Foto ini terpisah dari foto utama usaha. JPG/JPEG/PNG/WebP maksimal 5 MB per foto. Pilih ulang berkas jika validasi gagal.</p>
<?php $__currentLoopData = $content->menus->whereNotNull('image_path'); $__env->addLoop($__currentLoopData); foreach($__currentLoopData as $photo): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); ?><?php echo $__env->make('content.menu-photo-form',['legacy'=>true], array_diff_key(get_defined_vars(), ['__data' => 1, '__path' => 1]))->render(); ?><?php endforeach; $__env->popLoop(); $loop = $__env->getLastLoop(); ?>
<?php $__currentLoopData = $content->menuPhotos; $__env->addLoop($__currentLoopData); foreach($__currentLoopData as $photo): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); ?><?php echo $__env->make('content.menu-photo-form',['legacy'=>false], array_diff_key(get_defined_vars(), ['__data' => 1, '__path' => 1]))->render(); ?><?php endforeach; $__env->popLoop(); $loop = $__env->getLastLoop(); ?>
<h2>Tambah Foto Menu</h2><form method="post" enctype="multipart/form-data" action="<?php echo e(route('admin.menu-photos.save',$content)); ?>" data-submit-form><?php echo csrf_field(); ?><input type="hidden" name="request_key" value="<?php echo e((string)\Illuminate\Support\Str::uuid()); ?>"><label class="form-label">Pilih satu atau beberapa foto menu<input class="form-control" type="file" name="photos[]" multiple required accept=".jpg,.jpeg,.png,.webp"></label><button class="btn btn-primary" data-busy-label="Mengunggah…">Simpan Foto Menu</button></form><?php $__env->stopSection(); ?>

<?php echo $__env->make('layouts.portal', array_diff_key(get_defined_vars(), ['__data' => 1, '__path' => 1]))->render(); ?><?php /**PATH C:\Users\Risydha Lyna D.A\Downloads\new code SIPURI\sipuri\sipuri\resources\views/content/menus.blade.php ENDPATH**/ ?>
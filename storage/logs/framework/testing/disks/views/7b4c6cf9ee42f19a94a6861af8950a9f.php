<form class="cash-card cash-filter" method="get" action="<?php echo e(url()->current()); ?>"><div class="row g-3 align-items-end">
 <div class="col-sm-6 col-lg-3"><label class="form-label" for="cash-month">Bulan</label><select class="form-select" id="cash-month" name="month"><?php $__currentLoopData = \App\Support\Dues::months(); $__env->addLoop($__currentLoopData); foreach($__currentLoopData as $key=>$text): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); ?><option value="<?php echo e($key); ?>" <?php if($filters['month']===$key): echo 'selected'; endif; ?>><?php echo e($text); ?></option><?php endforeach; $__env->popLoop(); $loop = $__env->getLastLoop(); ?></select></div>
 <div class="col-sm-6 col-lg-2"><label class="form-label" for="cash-year">Tahun</label><input class="form-control" id="cash-year" type="number" min="2000" max="2100" name="year" value="<?php echo e($filters['year']); ?>" required></div>
 <?php if(isset($publicationStatus)): ?><div class="col-lg-3"><label class="form-label" for="publication-status">Status Publikasi</label><select class="form-select" name="publication_status" id="publication-status"><?php $__currentLoopData = ['all'=>'Semua Status','published'=>'Sudah Diterbitkan','unpublished'=>'Belum Diterbitkan','stale'=>'Perlu Diperbarui']; $__env->addLoop($__currentLoopData); foreach($__currentLoopData as $key=>$text): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); ?><option value="<?php echo e($key); ?>" <?php if($publicationStatus===$key): echo 'selected'; endif; ?>><?php echo e($text); ?></option><?php endforeach; $__env->popLoop(); $loop = $__env->getLastLoop(); ?></select></div><?php endif; ?>
 <div class="col-lg-auto d-flex gap-2"><button class="btn btn-primary" type="submit"><?php if (isset($component)) { $__componentOriginal3fe03fbe6817e10837568769285deafc = $component; } ?>
<?php if (isset($attributes)) { $__attributesOriginal3fe03fbe6817e10837568769285deafc = $attributes; } ?>
<?php $component = Illuminate\View\AnonymousComponent::resolve(['view' => 'components.login-icon','data' => ['name' => 'search']] + (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag ? $attributes->all() : [])); ?>
<?php $component->withName('login-icon'); ?>
<?php if ($component->shouldRender()): ?>
<?php $__env->startComponent($component->resolveView(), $component->data()); ?>
<?php if (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag): ?>
<?php $attributes = $attributes->except(\Illuminate\View\AnonymousComponent::ignoredParameterNames()); ?>
<?php endif; ?>
<?php $component->withAttributes(['name' => 'search']); ?>
<?php echo $__env->renderComponent(); ?>
<?php endif; ?>
<?php if (isset($__attributesOriginal3fe03fbe6817e10837568769285deafc)): ?>
<?php $attributes = $__attributesOriginal3fe03fbe6817e10837568769285deafc; ?>
<?php unset($__attributesOriginal3fe03fbe6817e10837568769285deafc); ?>
<?php endif; ?>
<?php if (isset($__componentOriginal3fe03fbe6817e10837568769285deafc)): ?>
<?php $component = $__componentOriginal3fe03fbe6817e10837568769285deafc; ?>
<?php unset($__componentOriginal3fe03fbe6817e10837568769285deafc); ?>
<?php endif; ?> Tampilkan</button><a class="btn btn-light" href="<?php echo e(url()->current()); ?>">Reset</a></div>
</div></form>
<?php /**PATH C:\Users\Risydha Lyna D.A\Downloads\new code SIPURI\sipuri\sipuri\resources\views/cash/filters.blade.php ENDPATH**/ ?>
<div class="business-detail">
<?php if($place->imageUrl()): ?><div class="business-photo"><img src="<?php echo e($place->imageUrl()); ?>" alt="<?php echo e($place->name); ?>"></div><?php endif; ?>
<div class="business-info"><p class="business-description"><?php echo e($place->description); ?></p><dl class="business-facts">
<div><dt>Alamat:</dt><dd><?php echo $__env->make('content.place-address', array_diff_key(get_defined_vars(), ['__data' => 1, '__path' => 1]))->render(); ?></dd></div>
<div><dt>Jam Operasional:</dt><dd><?php echo $__env->make('content.public-hours',['times'=>[$place->opens_at,$place->closes_at]], array_diff_key(get_defined_vars(), ['__data' => 1, '__path' => 1]))->render(); ?></dd></div>
<div><dt>Lokasi:</dt><dd><?php echo $__env->make('content.public-maps',['mapsUrl'=>$place->maps_url], array_diff_key(get_defined_vars(), ['__data' => 1, '__path' => 1]))->render(); ?></dd></div>
<div><dt>Menu:</dt><dd><?php echo $__env->make('content.public-menu-links', array_diff_key(get_defined_vars(), ['__data' => 1, '__path' => 1]))->render(); ?></dd></div>
</dl></div></div>
<?php /**PATH C:\Users\Risydha Lyna D.A\Downloads\new code SIPURI\sipuri\sipuri\resources\views/content/place-body.blade.php ENDPATH**/ ?>
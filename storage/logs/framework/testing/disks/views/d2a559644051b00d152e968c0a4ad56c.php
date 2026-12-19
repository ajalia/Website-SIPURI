<article class="public-content-card public-info-card culinary-info-card">
<?php echo $__env->make('content.card-picture',['item'=>$place], array_diff_key(get_defined_vars(), ['__data' => 1, '__path' => 1]))->render(); ?>
<h3 class="public-info-title"><?php echo e($place->name); ?></h3>
<button type="button" class="culinary-trigger" data-bs-toggle="modal" data-bs-target="#culinary-<?php echo e($place->id); ?>" aria-label="Lihat usaha <?php echo e($place->name); ?>"></button>
<p class="public-info-description"><?php echo e($place->description); ?></p>
<div class="public-info-row"><strong>Alamat:</strong> <span><?php echo $__env->make('content.place-address', array_diff_key(get_defined_vars(), ['__data' => 1, '__path' => 1]))->render(); ?></span></div>
<div class="public-info-row"><strong>Jam Operasional:</strong> <span><?php echo $__env->make('content.public-hours',['times'=>[$place->opens_at,$place->closes_at]], array_diff_key(get_defined_vars(), ['__data' => 1, '__path' => 1]))->render(); ?></span></div>
<div class="public-info-row"><strong>Lokasi:</strong> <span><?php echo $__env->make('content.public-maps',['mapsUrl'=>$place->maps_url], array_diff_key(get_defined_vars(), ['__data' => 1, '__path' => 1]))->render(); ?></span></div>
<div class="public-info-row"><strong>Menu:</strong> <?php echo $__env->make('content.public-menu-links', array_diff_key(get_defined_vars(), ['__data' => 1, '__path' => 1]))->render(); ?></div>
</article>
<?php /**PATH C:\Users\Risydha Lyna D.A\Downloads\new code SIPURI\sipuri\sipuri\resources\views/content/culinary-card.blade.php ENDPATH**/ ?>
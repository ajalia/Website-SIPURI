<article class="public-content-card public-info-card facility-info-card">
<?php echo $__env->make('content.card-picture',['item'=>$facility], array_diff_key(get_defined_vars(), ['__data' => 1, '__path' => 1]))->render(); ?>
<h3 class="public-info-title"><?php echo e($facility->name); ?></h3>
<p class="public-info-description"><?php echo e($facility->description); ?></p>
<div class="public-info-row"><strong>Jam Operasional:</strong> <span><?php echo $__env->make('content.public-hours',['times'=>$facility->facilityHours()], array_diff_key(get_defined_vars(), ['__data' => 1, '__path' => 1]))->render(); ?></span></div>
<div class="public-info-row"><strong>Jadwal:</strong> <span><?php if(filled($facility->facilityScheduleNote())): ?><?php echo e(preg_replace('/^\s*(?:Jadwal(?: Penggunaan)?|Jam Operasional)\s*:\s*/iu','',$facility->facilityScheduleNote())); ?><?php else: ?><span class="public-info-unavailable">Belum tersedia</span><?php endif; ?></span></div>
<div class="public-info-row"><strong>Lokasi:</strong> <span><?php echo $__env->make('content.public-maps',['mapsUrl'=>$facility->maps_url], array_diff_key(get_defined_vars(), ['__data' => 1, '__path' => 1]))->render(); ?></span></div>
</article>
<?php /**PATH C:\Users\Risydha Lyna D.A\Downloads\new code SIPURI\sipuri\sipuri\resources\views/content/facility-card.blade.php ENDPATH**/ ?>
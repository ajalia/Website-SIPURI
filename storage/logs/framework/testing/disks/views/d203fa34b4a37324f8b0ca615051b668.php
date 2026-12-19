<?php
 $valid=is_array($times??null)&&count($times)===2;
 if($valid)foreach($times as $time)if(!is_string($time)||!preg_match('/^(?:[01][0-9]|2[0-3]):[0-5][0-9]$/',$time))$valid=false;
?>
<?php if($valid): ?><?php echo e(str_replace(':','.',$times[0])); ?>–<?php echo e(str_replace(':','.',$times[1])); ?><?php else: ?><span class="public-info-unavailable">Belum tersedia</span><?php endif; ?>
<?php /**PATH C:\Users\Risydha Lyna D.A\Downloads\new code SIPURI\sipuri\sipuri\resources\views/content/public-hours.blade.php ENDPATH**/ ?>
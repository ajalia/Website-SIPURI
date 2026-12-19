<?php ($hasAddress=filled($place->block)&&filled($place->house_number)); ?>
<?php if($hasAddress): ?><?php if($place->maps_url): ?><a class="place-map" href="<?php echo e($place->maps_url); ?>" target="_blank" rel="noopener noreferrer"><?php if (isset($component)) { $__componentOriginalb54113e223eae70690118fc217a27ef6 = $component; } ?>
<?php if (isset($attributes)) { $__attributesOriginalb54113e223eae70690118fc217a27ef6 = $attributes; } ?>
<?php $component = Illuminate\View\AnonymousComponent::resolve(['view' => 'components.house-address','data' => ['block' => $place->block,'number' => $place->house_number]] + (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag ? $attributes->all() : [])); ?>
<?php $component->withName('house-address'); ?>
<?php if ($component->shouldRender()): ?>
<?php $__env->startComponent($component->resolveView(), $component->data()); ?>
<?php if (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag): ?>
<?php $attributes = $attributes->except(\Illuminate\View\AnonymousComponent::ignoredParameterNames()); ?>
<?php endif; ?>
<?php $component->withAttributes(['block' => \Illuminate\View\Compilers\BladeCompiler::sanitizeComponentAttribute($place->block),'number' => \Illuminate\View\Compilers\BladeCompiler::sanitizeComponentAttribute($place->house_number)]); ?>
<?php echo $__env->renderComponent(); ?>
<?php endif; ?>
<?php if (isset($__attributesOriginalb54113e223eae70690118fc217a27ef6)): ?>
<?php $attributes = $__attributesOriginalb54113e223eae70690118fc217a27ef6; ?>
<?php unset($__attributesOriginalb54113e223eae70690118fc217a27ef6); ?>
<?php endif; ?>
<?php if (isset($__componentOriginalb54113e223eae70690118fc217a27ef6)): ?>
<?php $component = $__componentOriginalb54113e223eae70690118fc217a27ef6; ?>
<?php unset($__componentOriginalb54113e223eae70690118fc217a27ef6); ?>
<?php endif; ?></a><?php else: ?><span><?php if (isset($component)) { $__componentOriginalb54113e223eae70690118fc217a27ef6 = $component; } ?>
<?php if (isset($attributes)) { $__attributesOriginalb54113e223eae70690118fc217a27ef6 = $attributes; } ?>
<?php $component = Illuminate\View\AnonymousComponent::resolve(['view' => 'components.house-address','data' => ['block' => $place->block,'number' => $place->house_number]] + (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag ? $attributes->all() : [])); ?>
<?php $component->withName('house-address'); ?>
<?php if ($component->shouldRender()): ?>
<?php $__env->startComponent($component->resolveView(), $component->data()); ?>
<?php if (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag): ?>
<?php $attributes = $attributes->except(\Illuminate\View\AnonymousComponent::ignoredParameterNames()); ?>
<?php endif; ?>
<?php $component->withAttributes(['block' => \Illuminate\View\Compilers\BladeCompiler::sanitizeComponentAttribute($place->block),'number' => \Illuminate\View\Compilers\BladeCompiler::sanitizeComponentAttribute($place->house_number)]); ?>
<?php echo $__env->renderComponent(); ?>
<?php endif; ?>
<?php if (isset($__attributesOriginalb54113e223eae70690118fc217a27ef6)): ?>
<?php $attributes = $__attributesOriginalb54113e223eae70690118fc217a27ef6; ?>
<?php unset($__attributesOriginalb54113e223eae70690118fc217a27ef6); ?>
<?php endif; ?>
<?php if (isset($__componentOriginalb54113e223eae70690118fc217a27ef6)): ?>
<?php $component = $__componentOriginalb54113e223eae70690118fc217a27ef6; ?>
<?php unset($__componentOriginalb54113e223eae70690118fc217a27ef6); ?>
<?php endif; ?></span><?php endif; ?> <?php else: ?><span class="public-info-unavailable">Belum tersedia</span><?php endif; ?>
<?php /**PATH C:\Users\Risydha Lyna D.A\Downloads\new code SIPURI\sipuri\sipuri\resources\views/content/place-address.blade.php ENDPATH**/ ?>
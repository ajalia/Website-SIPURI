<?php if(!auth()->check() || auth()->user()->role === \App\Enums\Role::Resident): ?>
<?php if (! (request()->routeIs('chat.*', '*.print', '*.printCash', '*.printResident'))): ?>
<a class="sipuri-chat-bubble" href="<?php echo e(route('chat.index')); ?>" aria-label="Buka chat Asisten SIPURI" title="Chat dengan Asisten SIPURI">
    <span class="sipuri-chat-bubble-label">Butuh bantuan?</span>
    <span class="sipuri-chat-bubble-icon"><?php if (isset($component)) { $__componentOriginalf89617bc2540d906ec904bf09fdd99e7 = $component; } ?>
<?php if (isset($attributes)) { $__attributesOriginalf89617bc2540d906ec904bf09fdd99e7 = $attributes; } ?>
<?php $component = Illuminate\View\AnonymousComponent::resolve(['view' => 'components.chat-icon','data' => ['width' => '28','height' => '28']] + (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag ? $attributes->all() : [])); ?>
<?php $component->withName('chat-icon'); ?>
<?php if ($component->shouldRender()): ?>
<?php $__env->startComponent($component->resolveView(), $component->data()); ?>
<?php if (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag): ?>
<?php $attributes = $attributes->except(\Illuminate\View\AnonymousComponent::ignoredParameterNames()); ?>
<?php endif; ?>
<?php $component->withAttributes(['width' => '28','height' => '28']); ?>
<?php echo $__env->renderComponent(); ?>
<?php endif; ?>
<?php if (isset($__attributesOriginalf89617bc2540d906ec904bf09fdd99e7)): ?>
<?php $attributes = $__attributesOriginalf89617bc2540d906ec904bf09fdd99e7; ?>
<?php unset($__attributesOriginalf89617bc2540d906ec904bf09fdd99e7); ?>
<?php endif; ?>
<?php if (isset($__componentOriginalf89617bc2540d906ec904bf09fdd99e7)): ?>
<?php $component = $__componentOriginalf89617bc2540d906ec904bf09fdd99e7; ?>
<?php unset($__componentOriginalf89617bc2540d906ec904bf09fdd99e7); ?>
<?php endif; ?></span>
</a>
<?php endif; ?>

<?php endif; ?>
<?php /**PATH C:\Users\Risydha Lyna D.A\Downloads\new code SIPURI\sipuri\sipuri\resources\views/components/chat-bubble.blade.php ENDPATH**/ ?>
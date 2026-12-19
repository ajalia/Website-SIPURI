<div class="dropdown account-menu"><button class="account-menu-toggle" type="button" data-bs-toggle="dropdown" aria-expanded="false" aria-label="Menu akun"><?php if (isset($component)) { $__componentOriginal3fe03fbe6817e10837568769285deafc = $component; } ?>
<?php if (isset($attributes)) { $__attributesOriginal3fe03fbe6817e10837568769285deafc = $attributes; } ?>
<?php $component = Illuminate\View\AnonymousComponent::resolve(['view' => 'components.login-icon','data' => ['name' => 'person']] + (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag ? $attributes->all() : [])); ?>
<?php $component->withName('login-icon'); ?>
<?php if ($component->shouldRender()): ?>
<?php $__env->startComponent($component->resolveView(), $component->data()); ?>
<?php if (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag): ?>
<?php $attributes = $attributes->except(\Illuminate\View\AnonymousComponent::ignoredParameterNames()); ?>
<?php endif; ?>
<?php $component->withAttributes(['name' => 'person']); ?>
<?php echo $__env->renderComponent(); ?>
<?php endif; ?>
<?php if (isset($__attributesOriginal3fe03fbe6817e10837568769285deafc)): ?>
<?php $attributes = $__attributesOriginal3fe03fbe6817e10837568769285deafc; ?>
<?php unset($__attributesOriginal3fe03fbe6817e10837568769285deafc); ?>
<?php endif; ?>
<?php if (isset($__componentOriginal3fe03fbe6817e10837568769285deafc)): ?>
<?php $component = $__componentOriginal3fe03fbe6817e10837568769285deafc; ?>
<?php unset($__componentOriginal3fe03fbe6817e10837568769285deafc); ?>
<?php endif; ?></button><ul class="dropdown-menu dropdown-menu-end"><li><span class="dropdown-item-text account-menu-name"><?php echo e(auth()->user()->name); ?></span></li><li><a class="dropdown-item" href="<?php echo e(route('account.settings')); ?>">Pengaturan Akun</a></li><?php if(auth()->user()->role===\App\Enums\Role::Admin): ?><li><a class="dropdown-item" href="<?php echo e(route('admin.accounts')); ?>">Kelola Akun</a></li><?php endif; ?><li><hr class="dropdown-divider"></li><li><form data-logout-trigger-form action="<?php echo e(route('logout')); ?>" method="post"><?php echo csrf_field(); ?><button class="dropdown-item" type="submit">Keluar</button></form></li></ul></div>
<?php /**PATH C:\Users\Risydha Lyna D.A\Downloads\new code SIPURI\sipuri\sipuri\resources\views/components/account-menu.blade.php ENDPATH**/ ?>
<header class="login-header">
    <div class="login-header-inner d-flex align-items-center justify-content-between flex-wrap">
        <?php if (isset($component)) { $__componentOriginal6328f0deb07a8bef5ad2cd5691beb925 = $component; } ?>
<?php if (isset($attributes)) { $__attributesOriginal6328f0deb07a8bef5ad2cd5691beb925 = $attributes; } ?>
<?php $component = Illuminate\View\AnonymousComponent::resolve(['view' => 'components.brand','data' => []] + (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag ? $attributes->all() : [])); ?>
<?php $component->withName('brand'); ?>
<?php if ($component->shouldRender()): ?>
<?php $__env->startComponent($component->resolveView(), $component->data()); ?>
<?php if (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag): ?>
<?php $attributes = $attributes->except(\Illuminate\View\AnonymousComponent::ignoredParameterNames()); ?>
<?php endif; ?>
<?php $component->withAttributes([]); ?>
<?php echo $__env->renderComponent(); ?>
<?php endif; ?>
<?php if (isset($__attributesOriginal6328f0deb07a8bef5ad2cd5691beb925)): ?>
<?php $attributes = $__attributesOriginal6328f0deb07a8bef5ad2cd5691beb925; ?>
<?php unset($__attributesOriginal6328f0deb07a8bef5ad2cd5691beb925); ?>
<?php endif; ?>
<?php if (isset($__componentOriginal6328f0deb07a8bef5ad2cd5691beb925)): ?>
<?php $component = $__componentOriginal6328f0deb07a8bef5ad2cd5691beb925; ?>
<?php unset($__componentOriginal6328f0deb07a8bef5ad2cd5691beb925); ?>
<?php endif; ?>
        <?php if(request()->routeIs('home')): ?>
            <button class="btn stitch-menu d-lg-none" type="button" data-bs-toggle="collapse" data-bs-target="#public-navigation" aria-controls="public-navigation" aria-expanded="false" aria-label="Buka navigasi"><?php if (isset($component)) { $__componentOriginal3fe03fbe6817e10837568769285deafc = $component; } ?>
<?php if (isset($attributes)) { $__attributesOriginal3fe03fbe6817e10837568769285deafc = $attributes; } ?>
<?php $component = Illuminate\View\AnonymousComponent::resolve(['view' => 'components.login-icon','data' => ['name' => 'menu']] + (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag ? $attributes->all() : [])); ?>
<?php $component->withName('login-icon'); ?>
<?php if ($component->shouldRender()): ?>
<?php $__env->startComponent($component->resolveView(), $component->data()); ?>
<?php if (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag): ?>
<?php $attributes = $attributes->except(\Illuminate\View\AnonymousComponent::ignoredParameterNames()); ?>
<?php endif; ?>
<?php $component->withAttributes(['name' => 'menu']); ?>
<?php echo $__env->renderComponent(); ?>
<?php endif; ?>
<?php if (isset($__attributesOriginal3fe03fbe6817e10837568769285deafc)): ?>
<?php $attributes = $__attributesOriginal3fe03fbe6817e10837568769285deafc; ?>
<?php unset($__attributesOriginal3fe03fbe6817e10837568769285deafc); ?>
<?php endif; ?>
<?php if (isset($__componentOriginal3fe03fbe6817e10837568769285deafc)): ?>
<?php $component = $__componentOriginal3fe03fbe6817e10837568769285deafc; ?>
<?php unset($__componentOriginal3fe03fbe6817e10837568769285deafc); ?>
<?php endif; ?></button>
            <nav id="public-navigation" class="collapse d-lg-flex public-navigation" aria-label="Navigasi utama">
                <a href="#beranda" data-public-section="beranda" aria-current="location">Beranda</a>
                <a href="#profil" data-public-section="profil">Profil</a><a href="#fasilitas" data-public-section="fasilitas">Fasilitas</a><a href="#kuliner" data-public-section="kuliner">Kuliner</a><a href="#pengurus" data-public-section="pengurus">Pengurus</a>
                <?php if(auth()->guard()->guest()): ?><a class="btn btn-primary" href="<?php echo e(route('login')); ?>">Masuk</a><?php endif; ?>
                <?php if(auth()->guard()->check()): ?><a class="btn btn-primary" href="<?php echo e(route('dashboard')); ?>">Buka Portal</a><?php if (isset($component)) { $__componentOriginal85c4e596d08293781c2783c1882283a0 = $component; } ?>
<?php if (isset($attributes)) { $__attributesOriginal85c4e596d08293781c2783c1882283a0 = $attributes; } ?>
<?php $component = Illuminate\View\AnonymousComponent::resolve(['view' => 'components.account-menu','data' => []] + (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag ? $attributes->all() : [])); ?>
<?php $component->withName('account-menu'); ?>
<?php if ($component->shouldRender()): ?>
<?php $__env->startComponent($component->resolveView(), $component->data()); ?>
<?php if (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag): ?>
<?php $attributes = $attributes->except(\Illuminate\View\AnonymousComponent::ignoredParameterNames()); ?>
<?php endif; ?>
<?php $component->withAttributes([]); ?>
<?php echo $__env->renderComponent(); ?>
<?php endif; ?>
<?php if (isset($__attributesOriginal85c4e596d08293781c2783c1882283a0)): ?>
<?php $attributes = $__attributesOriginal85c4e596d08293781c2783c1882283a0; ?>
<?php unset($__attributesOriginal85c4e596d08293781c2783c1882283a0); ?>
<?php endif; ?>
<?php if (isset($__componentOriginal85c4e596d08293781c2783c1882283a0)): ?>
<?php $component = $__componentOriginal85c4e596d08293781c2783c1882283a0; ?>
<?php unset($__componentOriginal85c4e596d08293781c2783c1882283a0); ?>
<?php endif; ?><?php endif; ?>
            </nav>
        <?php else: ?>
            <nav class="d-flex align-items-center gap-3" aria-label="Navigasi utama"><a class="login-back" href="<?php echo e(route('home')); ?>"><span aria-hidden="true">←</span> Kembali ke Beranda</a>
                <?php if(auth()->guard()->check()): ?><?php if (isset($component)) { $__componentOriginal85c4e596d08293781c2783c1882283a0 = $component; } ?>
<?php if (isset($attributes)) { $__attributesOriginal85c4e596d08293781c2783c1882283a0 = $attributes; } ?>
<?php $component = Illuminate\View\AnonymousComponent::resolve(['view' => 'components.account-menu','data' => []] + (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag ? $attributes->all() : [])); ?>
<?php $component->withName('account-menu'); ?>
<?php if ($component->shouldRender()): ?>
<?php $__env->startComponent($component->resolveView(), $component->data()); ?>
<?php if (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag): ?>
<?php $attributes = $attributes->except(\Illuminate\View\AnonymousComponent::ignoredParameterNames()); ?>
<?php endif; ?>
<?php $component->withAttributes([]); ?>
<?php echo $__env->renderComponent(); ?>
<?php endif; ?>
<?php if (isset($__attributesOriginal85c4e596d08293781c2783c1882283a0)): ?>
<?php $attributes = $__attributesOriginal85c4e596d08293781c2783c1882283a0; ?>
<?php unset($__attributesOriginal85c4e596d08293781c2783c1882283a0); ?>
<?php endif; ?>
<?php if (isset($__componentOriginal85c4e596d08293781c2783c1882283a0)): ?>
<?php $component = $__componentOriginal85c4e596d08293781c2783c1882283a0; ?>
<?php unset($__componentOriginal85c4e596d08293781c2783c1882283a0); ?>
<?php endif; ?><?php endif; ?>            </nav>
        <?php endif; ?>
    </div>
</header>
<?php /**PATH C:\Users\Risydha Lyna D.A\Downloads\new code SIPURI\sipuri\sipuri\resources\views/partials/public-header.blade.php ENDPATH**/ ?>
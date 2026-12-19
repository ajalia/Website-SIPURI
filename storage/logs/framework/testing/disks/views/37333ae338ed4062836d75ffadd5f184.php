<?php $__env->startSection('title','Beranda'); ?>
<?php $__env->startSection('page-class','home-page'); ?>
<?php $__env->startPush('styles'); ?><link rel="stylesheet" href="<?php echo e(asset('assets/public-content.css')); ?>?v=<?php echo e(filemtime(public_path('assets/public-content.css'))); ?>"><?php $__env->stopPush(); ?>
<?php $__env->startSection('content'); ?>
<?php ($bannerPhoto=$banner?->imageUrl()); ?>
<?php ($profilePhoto=$profile?->imageUrl()); ?>
<section id="beranda" class="public-hero"><div class="public-width row align-items-center g-5 mx-auto">
<div class="col-lg-6"><span class="login-badge">Perumahan Puri Indah Jatinangor</span><h1 class="public-content-text"><?php if($banner): ?><?php echo e($banner->name); ?><?php else: ?> Lingkungan Asri.<br>Warga Terhubung.<?php endif; ?></h1><p class="public-content-text"><?php echo e($banner?->description??'Kenali lingkungan Puri Indah dan akses layanan administrasi warga melalui SIPURI.'); ?></p><div class="d-flex flex-wrap align-items-center gap-3 mt-4"><?php if(auth()->guard()->check()): ?><a class="btn btn-light" href="<?php echo e(route('dashboard')); ?>"><?php if (isset($component)) { $__componentOriginal3fe03fbe6817e10837568769285deafc = $component; } ?>
<?php if (isset($attributes)) { $__attributesOriginal3fe03fbe6817e10837568769285deafc = $attributes; } ?>
<?php $component = Illuminate\View\AnonymousComponent::resolve(['view' => 'components.login-icon','data' => ['name' => 'login']] + (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag ? $attributes->all() : [])); ?>
<?php $component->withName('login-icon'); ?>
<?php if ($component->shouldRender()): ?>
<?php $__env->startComponent($component->resolveView(), $component->data()); ?>
<?php if (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag): ?>
<?php $attributes = $attributes->except(\Illuminate\View\AnonymousComponent::ignoredParameterNames()); ?>
<?php endif; ?>
<?php $component->withAttributes(['name' => 'login']); ?>
<?php echo $__env->renderComponent(); ?>
<?php endif; ?>
<?php if (isset($__attributesOriginal3fe03fbe6817e10837568769285deafc)): ?>
<?php $attributes = $__attributesOriginal3fe03fbe6817e10837568769285deafc; ?>
<?php unset($__attributesOriginal3fe03fbe6817e10837568769285deafc); ?>
<?php endif; ?>
<?php if (isset($__componentOriginal3fe03fbe6817e10837568769285deafc)): ?>
<?php $component = $__componentOriginal3fe03fbe6817e10837568769285deafc; ?>
<?php unset($__componentOriginal3fe03fbe6817e10837568769285deafc); ?>
<?php endif; ?> Buka Portal</a><?php else: ?><a class="btn btn-light" href="<?php echo e(route('login')); ?>"><?php if (isset($component)) { $__componentOriginal3fe03fbe6817e10837568769285deafc = $component; } ?>
<?php if (isset($attributes)) { $__attributesOriginal3fe03fbe6817e10837568769285deafc = $attributes; } ?>
<?php $component = Illuminate\View\AnonymousComponent::resolve(['view' => 'components.login-icon','data' => ['name' => 'login']] + (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag ? $attributes->all() : [])); ?>
<?php $component->withName('login-icon'); ?>
<?php if ($component->shouldRender()): ?>
<?php $__env->startComponent($component->resolveView(), $component->data()); ?>
<?php if (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag): ?>
<?php $attributes = $attributes->except(\Illuminate\View\AnonymousComponent::ignoredParameterNames()); ?>
<?php endif; ?>
<?php $component->withAttributes(['name' => 'login']); ?>
<?php echo $__env->renderComponent(); ?>
<?php endif; ?>
<?php if (isset($__attributesOriginal3fe03fbe6817e10837568769285deafc)): ?>
<?php $attributes = $__attributesOriginal3fe03fbe6817e10837568769285deafc; ?>
<?php unset($__attributesOriginal3fe03fbe6817e10837568769285deafc); ?>
<?php endif; ?>
<?php if (isset($__componentOriginal3fe03fbe6817e10837568769285deafc)): ?>
<?php $component = $__componentOriginal3fe03fbe6817e10837568769285deafc; ?>
<?php unset($__componentOriginal3fe03fbe6817e10837568769285deafc); ?>
<?php endif; ?> Masuk ke SIPURI</a><?php endif; ?><a class="public-hero-link" href="#fasilitas"><?php if (isset($component)) { $__componentOriginal3fe03fbe6817e10837568769285deafc = $component; } ?>
<?php if (isset($attributes)) { $__attributesOriginal3fe03fbe6817e10837568769285deafc = $attributes; } ?>
<?php $component = Illuminate\View\AnonymousComponent::resolve(['view' => 'components.login-icon','data' => ['name' => 'building']] + (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag ? $attributes->all() : [])); ?>
<?php $component->withName('login-icon'); ?>
<?php if ($component->shouldRender()): ?>
<?php $__env->startComponent($component->resolveView(), $component->data()); ?>
<?php if (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag): ?>
<?php $attributes = $attributes->except(\Illuminate\View\AnonymousComponent::ignoredParameterNames()); ?>
<?php endif; ?>
<?php $component->withAttributes(['name' => 'building']); ?>
<?php echo $__env->renderComponent(); ?>
<?php endif; ?>
<?php if (isset($__attributesOriginal3fe03fbe6817e10837568769285deafc)): ?>
<?php $attributes = $__attributesOriginal3fe03fbe6817e10837568769285deafc; ?>
<?php unset($__attributesOriginal3fe03fbe6817e10837568769285deafc); ?>
<?php endif; ?>
<?php if (isset($__componentOriginal3fe03fbe6817e10837568769285deafc)): ?>
<?php $component = $__componentOriginal3fe03fbe6817e10837568769285deafc; ?>
<?php unset($__componentOriginal3fe03fbe6817e10837568769285deafc); ?>
<?php endif; ?> Lihat Fasilitas</a></div><p class="public-location mt-4"><a href="https://maps.app.goo.gl/yRyHyivnBCoJ5TjA7?g_st=ac" target="_blank" rel="noopener noreferrer">Komplek Puri Indah, Jl. Cikeruh No. 12, Cikeruh, Jatinangor, Kabupaten Sumedang, Jawa Barat 45363.</a></p></div>
<div class="col-lg-5 offset-lg-1"><figure class="public-hero-image mb-0"><img src="<?php echo e($bannerPhoto??asset('assets/images/stitch-neighborhood.jpg')); ?>" alt="<?php echo e($bannerPhoto?'Foto utama kawasan':'Ilustrasi kawasan hunian hijau dari referensi desain'); ?>" width="640" height="480" fetchpriority="high"><figcaption>Kawasan Puri Indah Jatinangor</figcaption></figure></div>
</div></section>
<div class="public-width public-register-strip"><div class="d-flex align-items-center gap-3"><span class="public-round-icon"><?php if (isset($component)) { $__componentOriginal3fe03fbe6817e10837568769285deafc = $component; } ?>
<?php if (isset($attributes)) { $__attributesOriginal3fe03fbe6817e10837568769285deafc = $attributes; } ?>
<?php $component = Illuminate\View\AnonymousComponent::resolve(['view' => 'components.login-icon','data' => ['name' => 'people']] + (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag ? $attributes->all() : [])); ?>
<?php $component->withName('login-icon'); ?>
<?php if ($component->shouldRender()): ?>
<?php $__env->startComponent($component->resolveView(), $component->data()); ?>
<?php if (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag): ?>
<?php $attributes = $attributes->except(\Illuminate\View\AnonymousComponent::ignoredParameterNames()); ?>
<?php endif; ?>
<?php $component->withAttributes(['name' => 'people']); ?>
<?php echo $__env->renderComponent(); ?>
<?php endif; ?>
<?php if (isset($__attributesOriginal3fe03fbe6817e10837568769285deafc)): ?>
<?php $attributes = $__attributesOriginal3fe03fbe6817e10837568769285deafc; ?>
<?php unset($__attributesOriginal3fe03fbe6817e10837568769285deafc); ?>
<?php endif; ?>
<?php if (isset($__componentOriginal3fe03fbe6817e10837568769285deafc)): ?>
<?php $component = $__componentOriginal3fe03fbe6817e10837568769285deafc; ?>
<?php unset($__componentOriginal3fe03fbe6817e10837568769285deafc); ?>
<?php endif; ?></span><div><strong>Sudah menjadi warga Puri Indah?</strong><p class="mb-0">Pendaftaran akan diverifikasi oleh pengurus RT.</p></div></div><?php if(auth()->guard()->guest()): ?><a class="btn btn-primary" href="<?php echo e(route('register')); ?>"><?php if (isset($component)) { $__componentOriginal3fe03fbe6817e10837568769285deafc = $component; } ?>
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
<?php endif; ?> Daftar sebagai Warga</a><?php else: ?><a class="btn btn-primary" href="<?php echo e(route('dashboard')); ?>">Buka Portal Anda</a><?php endif; ?></div>
<section id="profil" class="public-section public-full-profile"><div class="row g-5 align-items-center"><div class="col-lg-5"><figure class="public-profile-image mb-0"><img src="<?php echo e($profilePhoto??asset('assets/images/stitch-entrance.jpg')); ?>" alt="<?php echo e($profilePhoto?'Foto pengenalan kawasan':'Ilustrasi gerbang kawasan dari referensi desain'); ?>" width="600" height="700" loading="lazy"><figcaption>Lingkungan Puri Indah</figcaption></figure></div><div class="col-lg-7"><span class="login-badge">Profil Kawasan</span><h2><?php echo e($profile?->name??'Mengenal Puri Indah'); ?></h2><p class="public-description public-content-text"><?php echo e($profile?->description??'Puri Indah merupakan lingkungan perumahan di Cikeruh, Jatinangor. Di sini, warga berbagi ruang tinggal, menggunakan fasilitas bersama, dan berkoordinasi dengan pengurus lingkungan.'); ?></p><div class="row g-3 mt-2"><?php $__currentLoopData = [['leaf','Lingkungan Asri','Setiap warga ikut menjaga kebersihan dan merawat lingkungan sekitar rumah.'],['people','Hidup Bertetangga','Warga saling menyapa, membantu, dan menghargai satu sama lain.'],['shield','Ketertiban dan Keamanan','Setiap warga ikut menjaga keamanan dan menaati aturan lingkungan.']]; $__env->addLoop($__currentLoopData); foreach($__currentLoopData as [$icon,$title,$text]): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); ?><div class="col-sm-4"><article class="public-feature"><span class="public-round-icon"><?php if (isset($component)) { $__componentOriginal3fe03fbe6817e10837568769285deafc = $component; } ?>
<?php if (isset($attributes)) { $__attributesOriginal3fe03fbe6817e10837568769285deafc = $attributes; } ?>
<?php $component = Illuminate\View\AnonymousComponent::resolve(['view' => 'components.login-icon','data' => ['name' => $icon]] + (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag ? $attributes->all() : [])); ?>
<?php $component->withName('login-icon'); ?>
<?php if ($component->shouldRender()): ?>
<?php $__env->startComponent($component->resolveView(), $component->data()); ?>
<?php if (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag): ?>
<?php $attributes = $attributes->except(\Illuminate\View\AnonymousComponent::ignoredParameterNames()); ?>
<?php endif; ?>
<?php $component->withAttributes(['name' => \Illuminate\View\Compilers\BladeCompiler::sanitizeComponentAttribute($icon)]); ?>
<?php echo $__env->renderComponent(); ?>
<?php endif; ?>
<?php if (isset($__attributesOriginal3fe03fbe6817e10837568769285deafc)): ?>
<?php $attributes = $__attributesOriginal3fe03fbe6817e10837568769285deafc; ?>
<?php unset($__attributesOriginal3fe03fbe6817e10837568769285deafc); ?>
<?php endif; ?>
<?php if (isset($__componentOriginal3fe03fbe6817e10837568769285deafc)): ?>
<?php $component = $__componentOriginal3fe03fbe6817e10837568769285deafc; ?>
<?php unset($__componentOriginal3fe03fbe6817e10837568769285deafc); ?>
<?php endif; ?></span><h3><?php echo e($title); ?></h3><p><?php echo e($text); ?></p></article></div><?php endforeach; $__env->popLoop(); $loop = $__env->getLastLoop(); ?></div></div></div></section>
<section id="fasilitas" class="public-section public-tinted"><div class="public-width"><div class="public-section-heading"><span class="login-badge">Sarana Bersama</span><h2>Fasilitas Lingkungan</h2><p>Kenali sarana bersama di lingkungan Puri Indah.</p></div><div class="public-info-grid facility-info-grid">
<?php if(!$hasFacilities): ?><?php echo $__env->make('content.facilities-fallback', array_diff_key(get_defined_vars(), ['__data' => 1, '__path' => 1]))->render(); ?><?php else: ?> <?php $__empty_1 = true; $__currentLoopData = $facilities; $__env->addLoop($__currentLoopData); foreach($__currentLoopData as $facility): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); $__empty_1 = false; ?><?php echo $__env->make('content.facility-card', array_diff_key(get_defined_vars(), ['__data' => 1, '__path' => 1]))->render(); ?><?php endforeach; $__env->popLoop(); $loop = $__env->getLastLoop(); if ($__empty_1): ?><p class="public-info-empty">Informasi fasilitas yang ditampilkan belum tersedia.</p><?php endif; ?> <?php endif; ?>
</div></div></section>
<section id="kuliner" class="public-section public-full-culinary"><div class="public-section-heading"><span class="login-badge">Usaha Warga</span><h2>Kuliner di Puri Indah</h2><p>Kenali pilihan tempat makan dan usaha kuliner di lingkungan Puri Indah.</p></div><div class="public-info-grid culinary-info-grid"><?php $__empty_1 = true; $__currentLoopData = $culinary; $__env->addLoop($__currentLoopData); foreach($__currentLoopData as $place): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); $__empty_1 = false; ?><?php echo $__env->make('content.culinary-card', array_diff_key(get_defined_vars(), ['__data' => 1, '__path' => 1]))->render(); ?><?php endforeach; $__env->popLoop(); $loop = $__env->getLastLoop(); if ($__empty_1): ?><p class="public-info-empty">Informasi kuliner belum tersedia.</p><?php endif; ?></div></section>
<?php $__currentLoopData = $culinary; $__env->addLoop($__currentLoopData); foreach($__currentLoopData as $place): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); ?><div class="modal fade culinary-modal" id="culinary-<?php echo e($place->id); ?>" tabindex="-1" aria-labelledby="culinary-title-<?php echo e($place->id); ?>" aria-hidden="true"><div class="modal-dialog modal-lg modal-dialog-scrollable"><div class="modal-content"><div class="modal-header business-modal-heading"><div><span class="business-eyebrow">Usaha Warga</span><h2 class="modal-title" id="culinary-title-<?php echo e($place->id); ?>"><?php echo e($place->name); ?></h2></div></div><div class="modal-body"><?php echo $__env->make('content.place-body', array_diff_key(get_defined_vars(), ['__data' => 1, '__path' => 1]))->render(); ?></div><div class="modal-footer"><button class="btn btn-secondary" type="button" data-bs-dismiss="modal">Tutup</button></div></div></div></div><?php endforeach; $__env->popLoop(); $loop = $__env->getLastLoop(); ?>
<section id="pengurus" class="public-section public-full-officers public-officers"><span class="login-badge">Pengurus Lingkungan</span><h2>Kenali Pengurus Puri Indah</h2><p>Nama, jabatan, dan wilayah pengurus lingkungan Puri Indah.</p><div class="officer-grid"><?php $__empty_1 = true; $__currentLoopData = $officers->sortBy(fn($o)=>($o->area_level==='RW'?(str_contains(strtolower($o->job_title),'ketua')?'0':'1'):'2').str_pad((string)$o->rt?->number,10,'0',STR_PAD_LEFT).str_pad((string)$o->id,10,'0',STR_PAD_LEFT)); $__env->addLoop($__currentLoopData); foreach($__currentLoopData as $officer): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); $__empty_1 = false; ?><div class="officer-grid-item"><article class="public-content-card officer-card"><span class="public-avatar"><?php if($officer->imageUrl()): ?><img src="<?php echo e($officer->imageUrl()); ?>" alt="Foto <?php echo e($officer->name); ?>" loading="lazy"><?php else: ?><?php if (isset($component)) { $__componentOriginal3fe03fbe6817e10837568769285deafc = $component; } ?>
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
<?php endif; ?><?php endif; ?></span><div class="officer-info"><h3><?php echo e($officer->name); ?></h3><p class="officer-role"><?php echo e($officer->job_title); ?></p><span class="officer-region"><?php echo e($officer->region()); ?></span></div></article></div><?php endforeach; $__env->popLoop(); $loop = $__env->getLastLoop(); if ($__empty_1): ?><div class="col-12"><div class="public-content-card public-content-empty"><?php if (isset($component)) { $__componentOriginal3fe03fbe6817e10837568769285deafc = $component; } ?>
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
<?php endif; ?><p>Profil pengurus publik belum tersedia. Untuk bantuan, hubungi pengurus lingkungan secara langsung.</p></div></div><?php endif; ?></div></section>
<section class="public-width public-service-wrap"><div class="public-service"><h2>Akses Layanan Warga</h2><p>Masuk untuk melihat tagihan dan laporan keuangan. Belum punya akun? Daftar terlebih dahulu untuk diverifikasi pengurus RT.</p><div class="d-flex flex-wrap align-items-center gap-3 mt-4"><?php if(auth()->guard()->check()): ?><a class="btn btn-light" href="<?php echo e(route('dashboard')); ?>">Buka Portal</a><?php else: ?><a class="btn btn-light" href="<?php echo e(route('login')); ?>"><?php if (isset($component)) { $__componentOriginal3fe03fbe6817e10837568769285deafc = $component; } ?>
<?php if (isset($attributes)) { $__attributesOriginal3fe03fbe6817e10837568769285deafc = $attributes; } ?>
<?php $component = Illuminate\View\AnonymousComponent::resolve(['view' => 'components.login-icon','data' => ['name' => 'login']] + (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag ? $attributes->all() : [])); ?>
<?php $component->withName('login-icon'); ?>
<?php if ($component->shouldRender()): ?>
<?php $__env->startComponent($component->resolveView(), $component->data()); ?>
<?php if (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag): ?>
<?php $attributes = $attributes->except(\Illuminate\View\AnonymousComponent::ignoredParameterNames()); ?>
<?php endif; ?>
<?php $component->withAttributes(['name' => 'login']); ?>
<?php echo $__env->renderComponent(); ?>
<?php endif; ?>
<?php if (isset($__attributesOriginal3fe03fbe6817e10837568769285deafc)): ?>
<?php $attributes = $__attributesOriginal3fe03fbe6817e10837568769285deafc; ?>
<?php unset($__attributesOriginal3fe03fbe6817e10837568769285deafc); ?>
<?php endif; ?>
<?php if (isset($__componentOriginal3fe03fbe6817e10837568769285deafc)): ?>
<?php $component = $__componentOriginal3fe03fbe6817e10837568769285deafc; ?>
<?php unset($__componentOriginal3fe03fbe6817e10837568769285deafc); ?>
<?php endif; ?> Masuk ke SIPURI</a><?php endif; ?> <?php if(auth()->guard()->guest()): ?><a class="public-hero-link" href="<?php echo e(route('register')); ?>">Daftar sebagai Warga</a><?php endif; ?></div></div></section>
<?php $__env->stopSection(); ?>
<?php $__env->startPush('scripts'); ?><script src="<?php echo e(asset('assets/public-home.js')); ?>?v=<?php echo e(filemtime(public_path('assets/public-home.js'))); ?>" defer></script><?php $__env->stopPush(); ?>

<?php echo $__env->make('layouts.auth', array_diff_key(get_defined_vars(), ['__data' => 1, '__path' => 1]))->render(); ?><?php /**PATH C:\Users\Risydha Lyna D.A\Downloads\new code SIPURI\sipuri\sipuri\resources\views/home.blade.php ENDPATH**/ ?>
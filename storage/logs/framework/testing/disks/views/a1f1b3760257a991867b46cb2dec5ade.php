<?php $__env->startSection('title','Kelola '.$labels[0]); ?>
<?php $__env->startSection('page-title','Konten Publik'); ?>
<?php echo $__env->make('content.assets', array_diff_key(get_defined_vars(), ['__data' => 1, '__path' => 1]))->render(); ?>
<?php $__env->startSection('content'); ?>
<div class="staff-module content-module"><a class="content-back" href="<?php echo e(route('admin.content.index')); ?>">← Kembali ke Konten Publik</a><section class="staff-card staff-heading"><div><h1>Kelola <?php echo e($labels[0]); ?></h1><p class="mb-0">Kelola informasi <?php echo e(mb_strtolower($labels[0])); ?> yang ditampilkan pada beranda publik SIPURI.</p></div><a class="btn btn-primary" href="<?php echo e(route('admin.content.create',['section'=>$section])); ?>">+ Tambah <?php echo e($labels[1]); ?></a></section>
<?php if($section==='pengurus'): ?><p class="form-text mb-4">Profil publik terpisah dari akun login. Penyimpanan atau penyembunyian profil tidak mengubah akun dan hak akses.</p><?php endif; ?>
<section class="staff-card content-table-card"><table class="table content-table align-middle mb-0"><thead><tr><th>Foto</th><th><?php echo e($section==='kuliner'?'Nama Tempat Makan':'Nama '.$labels[1]); ?></th><?php if($section==='pengurus'): ?><th>Jabatan</th><th>Wilayah</th><?php else: ?> <?php if($section==='kuliner'): ?><th>Lokasi</th><?php endif; ?><th>Keterangan</th><?php endif; ?><th>Status Tampil</th><th class="content-actions-column">Aksi</th></tr></thead><tbody>
<?php $__empty_1 = true; $__currentLoopData = $items; $__env->addLoop($__currentLoopData); foreach($__currentLoopData as $item): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); $__empty_1 = false; ?><tr><td data-label="Foto"><?php if($item->imageUrl()): ?><img class="content-thumb content-thumb-<?php echo e($section); ?>" src="<?php echo e($item->imageUrl()); ?>" alt="Foto <?php echo e($item->name); ?>" loading="lazy"><?php else: ?><span class="content-thumb content-placeholder"><?php if (isset($component)) { $__componentOriginal3fe03fbe6817e10837568769285deafc = $component; } ?>
<?php if (isset($attributes)) { $__attributesOriginal3fe03fbe6817e10837568769285deafc = $attributes; } ?>
<?php $component = Illuminate\View\AnonymousComponent::resolve(['view' => 'components.login-icon','data' => ['name' => match($section){'pengurus'=>'person','kuliner'=>'food',default=>'building'}]] + (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag ? $attributes->all() : [])); ?>
<?php $component->withName('login-icon'); ?>
<?php if ($component->shouldRender()): ?>
<?php $__env->startComponent($component->resolveView(), $component->data()); ?>
<?php if (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag): ?>
<?php $attributes = $attributes->except(\Illuminate\View\AnonymousComponent::ignoredParameterNames()); ?>
<?php endif; ?>
<?php $component->withAttributes(['name' => \Illuminate\View\Compilers\BladeCompiler::sanitizeComponentAttribute(match($section){'pengurus'=>'person','kuliner'=>'food',default=>'building'})]); ?>
<?php echo $__env->renderComponent(); ?>
<?php endif; ?>
<?php if (isset($__attributesOriginal3fe03fbe6817e10837568769285deafc)): ?>
<?php $attributes = $__attributesOriginal3fe03fbe6817e10837568769285deafc; ?>
<?php unset($__attributesOriginal3fe03fbe6817e10837568769285deafc); ?>
<?php endif; ?>
<?php if (isset($__componentOriginal3fe03fbe6817e10837568769285deafc)): ?>
<?php $component = $__componentOriginal3fe03fbe6817e10837568769285deafc; ?>
<?php unset($__componentOriginal3fe03fbe6817e10837568769285deafc); ?>
<?php endif; ?></span><?php endif; ?></td><td data-label="Nama"><strong><?php echo e($item->name); ?></strong></td>
<?php if($section==='pengurus'): ?><td data-label="Jabatan"><?php echo e($item->job_title); ?></td><td data-label="Wilayah"><?php echo e($item->region()); ?></td><?php else: ?> <?php if($section==='kuliner'): ?><td data-label="Lokasi"><?php if (isset($component)) { $__componentOriginalb54113e223eae70690118fc217a27ef6 = $component; } ?>
<?php if (isset($attributes)) { $__attributesOriginalb54113e223eae70690118fc217a27ef6 = $attributes; } ?>
<?php $component = Illuminate\View\AnonymousComponent::resolve(['view' => 'components.house-address','data' => ['block' => $item->block,'number' => $item->house_number]] + (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag ? $attributes->all() : [])); ?>
<?php $component->withName('house-address'); ?>
<?php if ($component->shouldRender()): ?>
<?php $__env->startComponent($component->resolveView(), $component->data()); ?>
<?php if (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag): ?>
<?php $attributes = $attributes->except(\Illuminate\View\AnonymousComponent::ignoredParameterNames()); ?>
<?php endif; ?>
<?php $component->withAttributes(['block' => \Illuminate\View\Compilers\BladeCompiler::sanitizeComponentAttribute($item->block),'number' => \Illuminate\View\Compilers\BladeCompiler::sanitizeComponentAttribute($item->house_number)]); ?>
<?php echo $__env->renderComponent(); ?>
<?php endif; ?>
<?php if (isset($__attributesOriginalb54113e223eae70690118fc217a27ef6)): ?>
<?php $attributes = $__attributesOriginalb54113e223eae70690118fc217a27ef6; ?>
<?php unset($__attributesOriginalb54113e223eae70690118fc217a27ef6); ?>
<?php endif; ?>
<?php if (isset($__componentOriginalb54113e223eae70690118fc217a27ef6)): ?>
<?php $component = $__componentOriginalb54113e223eae70690118fc217a27ef6; ?>
<?php unset($__componentOriginalb54113e223eae70690118fc217a27ef6); ?>
<?php endif; ?></td><?php endif; ?><td data-label="Keterangan"><div><p class="content-text mb-0"><?php echo e($item->description); ?></p><?php if($section==='kuliner'): ?><small class="d-block mt-2">Jam operasional: <?php echo e($item->hours()); ?></small><?php endif; ?></div></td><?php endif; ?>
<td data-label="Status Tampil"><span class="staff-badge <?php echo e($item->is_visible?'staff-active':'staff-inactive'); ?>"><?php echo e($item->is_visible?'Tampil':'Disembunyikan'); ?></span></td><td data-label="Aksi"><div class="content-row-actions"><?php if($section==='kuliner'): ?><a class="btn btn-light" href="<?php echo e(route('admin.menus.index',$item)); ?>">Menu</a><?php endif; ?> <a class="btn btn-light" href="<?php echo e(route('admin.content.edit',['section'=>$section,'content'=>$item->id])); ?>">Edit</a><a class="btn btn-light" href="<?php echo e(route('admin.content.confirm',['section'=>$section,'content'=>$item->id])); ?>"><?php echo e($item->is_visible?'Sembunyikan':'Tampilkan'); ?></a></div></td></tr>
<?php endforeach; $__env->popLoop(); $loop = $__env->getLastLoop(); if ($__empty_1): ?><tr><td colspan="7"><div class="staff-empty"><?php if (isset($component)) { $__componentOriginal3fe03fbe6817e10837568769285deafc = $component; } ?>
<?php if (isset($attributes)) { $__attributesOriginal3fe03fbe6817e10837568769285deafc = $attributes; } ?>
<?php $component = Illuminate\View\AnonymousComponent::resolve(['view' => 'components.login-icon','data' => ['name' => $section==='kuliner'?'food':($section==='pengurus'?'person':'building')]] + (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag ? $attributes->all() : [])); ?>
<?php $component->withName('login-icon'); ?>
<?php if ($component->shouldRender()): ?>
<?php $__env->startComponent($component->resolveView(), $component->data()); ?>
<?php if (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag): ?>
<?php $attributes = $attributes->except(\Illuminate\View\AnonymousComponent::ignoredParameterNames()); ?>
<?php endif; ?>
<?php $component->withAttributes(['name' => \Illuminate\View\Compilers\BladeCompiler::sanitizeComponentAttribute($section==='kuliner'?'food':($section==='pengurus'?'person':'building'))]); ?>
<?php echo $__env->renderComponent(); ?>
<?php endif; ?>
<?php if (isset($__attributesOriginal3fe03fbe6817e10837568769285deafc)): ?>
<?php $attributes = $__attributesOriginal3fe03fbe6817e10837568769285deafc; ?>
<?php unset($__attributesOriginal3fe03fbe6817e10837568769285deafc); ?>
<?php endif; ?>
<?php if (isset($__componentOriginal3fe03fbe6817e10837568769285deafc)): ?>
<?php $component = $__componentOriginal3fe03fbe6817e10837568769285deafc; ?>
<?php unset($__componentOriginal3fe03fbe6817e10837568769285deafc); ?>
<?php endif; ?><h2>Belum Ada <?php echo e($labels[1]); ?></h2><p>Tambahkan informasi yang telah diperiksa untuk beranda publik.</p></div></td></tr><?php endif; ?></tbody></table><div class="staff-pagination"><p>Menampilkan <?php echo e($items->count()); ?> dari <?php echo e($items->total()); ?> catatan.</p><?php echo e($items->links()); ?></div></section>
<?php if(($mode??'')==='edit'): ?><?php echo $__env->make('content.form', array_diff_key(get_defined_vars(), ['__data' => 1, '__path' => 1]))->render(); ?><?php elseif(($mode??'')==='visibility'): ?>
<?php if (isset($component)) { $__componentOriginal77fb0c0078da91e8a628f9df49588f32 = $component; } ?>
<?php if (isset($attributes)) { $__attributesOriginal77fb0c0078da91e8a628f9df49588f32 = $attributes; } ?>
<?php $component = Illuminate\View\AnonymousComponent::resolve(['view' => 'components.rt-modal','data' => ['id' => 'content-visibility','title' => $visible?'Tampilkan Konten?':'Sembunyikan Konten?','reopen' => true]] + (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag ? $attributes->all() : [])); ?>
<?php $component->withName('rt-modal'); ?>
<?php if ($component->shouldRender()): ?>
<?php $__env->startComponent($component->resolveView(), $component->data()); ?>
<?php if (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag): ?>
<?php $attributes = $attributes->except(\Illuminate\View\AnonymousComponent::ignoredParameterNames()); ?>
<?php endif; ?>
<?php $component->withAttributes(['id' => 'content-visibility','title' => \Illuminate\View\Compilers\BladeCompiler::sanitizeComponentAttribute($visible?'Tampilkan Konten?':'Sembunyikan Konten?'),'reopen' => true]); ?><form method="post" action="<?php echo e(route('admin.content.visibility',['section'=>$section,'content'=>$record->id])); ?>" data-submit-form><?php echo csrf_field(); ?><input type="hidden" name="request_key" value="<?php echo e($requestKey); ?>"><div class="modal-body"><?php if (isset($component)) { $__componentOriginalfef1db476c5f057e11245371b0abe955 = $component; } ?>
<?php if (isset($attributes)) { $__attributesOriginalfef1db476c5f057e11245371b0abe955 = $attributes; } ?>
<?php $component = Illuminate\View\AnonymousComponent::resolve(['view' => 'components.rt-errors','data' => []] + (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag ? $attributes->all() : [])); ?>
<?php $component->withName('rt-errors'); ?>
<?php if ($component->shouldRender()): ?>
<?php $__env->startComponent($component->resolveView(), $component->data()); ?>
<?php if (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag): ?>
<?php $attributes = $attributes->except(\Illuminate\View\AnonymousComponent::ignoredParameterNames()); ?>
<?php endif; ?>
<?php $component->withAttributes([]); ?>
<?php echo $__env->renderComponent(); ?>
<?php endif; ?>
<?php if (isset($__attributesOriginalfef1db476c5f057e11245371b0abe955)): ?>
<?php $attributes = $__attributesOriginalfef1db476c5f057e11245371b0abe955; ?>
<?php unset($__attributesOriginalfef1db476c5f057e11245371b0abe955); ?>
<?php endif; ?>
<?php if (isset($__componentOriginalfef1db476c5f057e11245371b0abe955)): ?>
<?php $component = $__componentOriginalfef1db476c5f057e11245371b0abe955; ?>
<?php unset($__componentOriginalfef1db476c5f057e11245371b0abe955); ?>
<?php endif; ?><p><?php echo e($visible?'Tampilkan':'Sembunyikan'); ?> <strong><?php echo e($record->name); ?></strong> <?php echo e($visible?'di':'dari'); ?> beranda publik?</p><p>Catatan dan foto tetap disimpan. Tindakan ini tidak mengubah akun login, transaksi, atau hak akses.</p><div class="form-check"><input class="form-check-input" id="content-confirmed" name="confirmed" type="checkbox" value="1" required><label class="form-check-label" for="content-confirmed">Saya mengonfirmasi perubahan status tampil konten ini.</label></div></div><div class="modal-footer"><button class="btn btn-light" type="button" data-bs-dismiss="modal">Batal</button><button class="btn btn-primary" type="submit" data-busy-label="Menyimpan…"><?php echo e($visible?'Ya, Tampilkan':'Ya, Sembunyikan'); ?></button></div></form> <?php echo $__env->renderComponent(); ?>
<?php endif; ?>
<?php if (isset($__attributesOriginal77fb0c0078da91e8a628f9df49588f32)): ?>
<?php $attributes = $__attributesOriginal77fb0c0078da91e8a628f9df49588f32; ?>
<?php unset($__attributesOriginal77fb0c0078da91e8a628f9df49588f32); ?>
<?php endif; ?>
<?php if (isset($__componentOriginal77fb0c0078da91e8a628f9df49588f32)): ?>
<?php $component = $__componentOriginal77fb0c0078da91e8a628f9df49588f32; ?>
<?php unset($__componentOriginal77fb0c0078da91e8a628f9df49588f32); ?>
<?php endif; ?>
<?php endif; ?></div>
<?php $__env->stopSection(); ?>

<?php echo $__env->make('layouts.portal', array_diff_key(get_defined_vars(), ['__data' => 1, '__path' => 1]))->render(); ?><?php /**PATH C:\Users\Risydha Lyna D.A\Downloads\new code SIPURI\sipuri\sipuri\resources\views/content/list.blade.php ENDPATH**/ ?>
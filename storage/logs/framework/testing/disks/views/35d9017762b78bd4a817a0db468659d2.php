<?php $__env->startSection('title','Kelola Akun Pengurus'); ?>
<?php $__env->startSection('page-title','Kelola Akun'); ?>
<?php echo $__env->make('admin.staff-assets', array_diff_key(get_defined_vars(), ['__data' => 1, '__path' => 1]))->render(); ?>
<?php $__env->startSection('content'); ?>
<div class="staff-module">
<div class="staff-heading"><div><h1>Kelola Akun Pengurus</h1><p class="mb-0">Buat dan kelola akun Pengurus RT dan Bendahara.</p></div><button class="btn btn-primary" type="button" data-bs-toggle="modal" data-bs-target="#staff-add"><?php if (isset($component)) { $__componentOriginal3fe03fbe6817e10837568769285deafc = $component; } ?>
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
<?php endif; ?> Tambah Akun</button></div>
<?php if(isset($temporary)): ?><section class="staff-card staff-created mb-4" role="status"><h2>Akun Pengurus Berhasil Dibuat</h2><p>Daftar dan ringkasan diperbarui dengan filter Semua. Sampaikan username dan sandi sementara secara pribadi kepada pemilik akun.</p><div class="alert alert-warning">Sandi hanya ditampilkan pada respons ini. Jangan simpan dalam foto, file, log, atau pesan grup. Akun wajib mengganti sandi saat login pertama.</div><p>Username: <strong><?php echo e($created->username); ?></strong></p><label class="form-label" for="staff-temporary">Sandi Sementara</label><input class="form-control account-temporary" id="staff-temporary" type="text" readonly data-ephemeral-secret autocomplete="off" spellcheck="false" value="<?php echo e($temporary); ?>"><a class="btn btn-light mt-3" href="<?php echo e(route('admin.accounts')); ?>">Selesai</a></section><?php endif; ?>
<?php $__currentLoopData = $conflicts; $__env->addLoop($__currentLoopData); foreach($__currentLoopData as $conflict): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); ?><div class="alert alert-warning"><?php echo e($conflict); ?> Tidak ada akun yang dihapus atau dinonaktifkan otomatis.</div><?php endforeach; $__env->popLoop(); $loop = $__env->getLastLoop(); ?>
<div class="row g-3 mb-4 staff-summary"><?php $__currentLoopData = ['total'=>['Total Akun Pengurus','people'],'active'=>['Pengurus Aktif','check'],'inactive'=>['Pengurus Nonaktif','info']]; $__env->addLoop($__currentLoopData); foreach($__currentLoopData as $key=>[$title,$icon]): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); ?><div class="col-md-4"><section class="staff-card"><div><h2><?php echo e($title); ?></h2><strong><?php echo e($summary[$key]); ?> Akun</strong></div><span class="staff-summary-icon staff-summary-<?php echo e($key); ?>"><?php if (isset($component)) { $__componentOriginal3fe03fbe6817e10837568769285deafc = $component; } ?>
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
<?php endif; ?></span></section></div><?php endforeach; $__env->popLoop(); $loop = $__env->getLastLoop(); ?></div>
<form class="staff-card staff-filter mb-4" method="get" action="<?php echo e(route('admin.accounts')); ?>"><div class="row g-3 align-items-end"><div class="col-lg-4"><label class="form-label" for="staff-search">Nama atau Username</label><input class="form-control" id="staff-search" name="q" maxlength="100" value="<?php echo e($filters['q']); ?>" placeholder="Cari nama atau username"></div><div class="col-sm-6 col-lg-3"><label class="form-label" for="staff-role-filter">Peran</label><select class="form-select" id="staff-role-filter" name="role"><?php $__currentLoopData = ['all'=>'Semua Peran','rt'=>'Pengurus RT','bendahara'=>'Bendahara']; $__env->addLoop($__currentLoopData); foreach($__currentLoopData as $key=>$label): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); ?><option value="<?php echo e($key); ?>" <?php if($filters['role']===$key): echo 'selected'; endif; ?>><?php echo e($label); ?></option><?php endforeach; $__env->popLoop(); $loop = $__env->getLastLoop(); ?></select></div><div class="col-sm-6 col-lg-3"><label class="form-label" for="staff-status-filter">Status</label><select class="form-select" id="staff-status-filter" name="status"><?php $__currentLoopData = ['all'=>'Semua Status','active'=>'Aktif','inactive'=>'Nonaktif']; $__env->addLoop($__currentLoopData); foreach($__currentLoopData as $key=>$label): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); ?><option value="<?php echo e($key); ?>" <?php if($filters['status']===$key): echo 'selected'; endif; ?>><?php echo e($label); ?></option><?php endforeach; $__env->popLoop(); $loop = $__env->getLastLoop(); ?></select></div><div class="col-lg-2 staff-filter-actions"><button class="btn btn-primary" type="submit">Cari</button><a class="btn btn-light" href="<?php echo e(route('admin.accounts')); ?>">Reset</a></div></div></form>
<section class="staff-card staff-table-card"><table class="table staff-table align-middle mb-0"><thead><tr><th>Nama Lengkap</th><th>Username</th><th>Peran</th><th>Wilayah</th><th>Status</th><th class="staff-action-cell">Aksi</th></tr></thead><tbody><?php $__empty_1 = true; $__currentLoopData = $accounts; $__env->addLoop($__currentLoopData); foreach($__currentLoopData as $account): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); $__empty_1 = false; ?><tr><td data-label="Nama Lengkap"><strong><?php echo e($account->name); ?></strong></td><td data-label="Username"><?php echo e($account->username); ?></td><td data-label="Peran"><span class="staff-badge staff-role-<?php echo e($account->role->value); ?>"><?php echo e($account->role->label()); ?></span></td><td data-label="Wilayah"><?php echo e($account->role===\App\Enums\Role::Treasurer?'RW 07':(($account->rt?->label()??'RT belum ditentukan').' · RW 07')); ?></td><td data-label="Status"><span class="staff-badge <?php echo e($account->is_active?'staff-active':'staff-inactive'); ?>"><?php echo e($account->is_active?'Aktif':'Nonaktif'); ?></span></td><td class="staff-action-cell" data-label="Aksi"><a class="btn btn-light" href="<?php echo e(route('admin.accounts.manage',['target'=>$account->id]+$filters+['page'=>$accounts->currentPage()])); ?>">Kelola</a></td></tr><?php endforeach; $__env->popLoop(); $loop = $__env->getLastLoop(); if ($__empty_1): ?><tr><td colspan="6"><div class="staff-empty"><?php if (isset($component)) { $__componentOriginal3fe03fbe6817e10837568769285deafc = $component; } ?>
<?php if (isset($attributes)) { $__attributesOriginal3fe03fbe6817e10837568769285deafc = $attributes; } ?>
<?php $component = Illuminate\View\AnonymousComponent::resolve(['view' => 'components.login-icon','data' => ['name' => 'search']] + (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag ? $attributes->all() : [])); ?>
<?php $component->withName('login-icon'); ?>
<?php if ($component->shouldRender()): ?>
<?php $__env->startComponent($component->resolveView(), $component->data()); ?>
<?php if (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag): ?>
<?php $attributes = $attributes->except(\Illuminate\View\AnonymousComponent::ignoredParameterNames()); ?>
<?php endif; ?>
<?php $component->withAttributes(['name' => 'search']); ?>
<?php echo $__env->renderComponent(); ?>
<?php endif; ?>
<?php if (isset($__attributesOriginal3fe03fbe6817e10837568769285deafc)): ?>
<?php $attributes = $__attributesOriginal3fe03fbe6817e10837568769285deafc; ?>
<?php unset($__attributesOriginal3fe03fbe6817e10837568769285deafc); ?>
<?php endif; ?>
<?php if (isset($__componentOriginal3fe03fbe6817e10837568769285deafc)): ?>
<?php $component = $__componentOriginal3fe03fbe6817e10837568769285deafc; ?>
<?php unset($__componentOriginal3fe03fbe6817e10837568769285deafc); ?>
<?php endif; ?><h2>Tidak Ada Akun Pengurus Ditemukan</h2><p>Tidak ditemukan akun yang sesuai dengan pencarian atau filter.</p><a class="btn btn-light" href="<?php echo e(route('admin.accounts')); ?>">Reset Filter</a></div></td></tr><?php endif; ?></tbody></table><div class="staff-pagination"><p>Menampilkan <?php echo e($accounts->count()); ?> dari <?php echo e($accounts->total()); ?> hasil sesuai filter. Ringkasan mencakup seluruh akun pengurus.</p><?php echo e($accounts->links()); ?></div></section>
<p class="mt-4"><a class="btn btn-light" href="<?php echo e(route('admin.resident-recovery')); ?>">Pemulihan Kata Sandi Warga</a></p>
<?php if (isset($component)) { $__componentOriginal77fb0c0078da91e8a628f9df49588f32 = $component; } ?>
<?php if (isset($attributes)) { $__attributesOriginal77fb0c0078da91e8a628f9df49588f32 = $attributes; } ?>
<?php $component = Illuminate\View\AnonymousComponent::resolve(['view' => 'components.rt-modal','data' => ['id' => 'staff-add','title' => 'Tambah Akun Pengurus','reopen' => !isset($target) && $errors->any() && old('staff_form')==='create']] + (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag ? $attributes->all() : [])); ?>
<?php $component->withName('rt-modal'); ?>
<?php if ($component->shouldRender()): ?>
<?php $__env->startComponent($component->resolveView(), $component->data()); ?>
<?php if (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag): ?>
<?php $attributes = $attributes->except(\Illuminate\View\AnonymousComponent::ignoredParameterNames()); ?>
<?php endif; ?>
<?php $component->withAttributes(['id' => 'staff-add','title' => 'Tambah Akun Pengurus','reopen' => \Illuminate\View\Compilers\BladeCompiler::sanitizeComponentAttribute(!isset($target) && $errors->any() && old('staff_form')==='create')]); ?><form action="<?php echo e(route('admin.accounts.store')); ?>" method="post" data-submit-form><?php echo csrf_field(); ?><input type="hidden" name="staff_form" value="create"><input type="hidden" name="request_key" value="<?php echo e($requestKey); ?>"><div class="modal-body"><?php if (isset($component)) { $__componentOriginalfef1db476c5f057e11245371b0abe955 = $component; } ?>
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
<?php endif; ?><div class="mb-3"><label class="form-label" for="staff-name">Nama Lengkap</label><input class="form-control" id="staff-name" name="name" maxlength="150" value="<?php echo e(old('staff_form')==='create'?old('name'):''); ?>" required autocomplete="off"></div><div class="mb-3"><label class="form-label" for="staff-username">Username</label><input class="form-control" id="staff-username" name="username" minlength="3" maxlength="50" pattern="[A-Za-z0-9][A-Za-z0-9._]*" value="<?php echo e(old('staff_form')==='create'?old('username'):''); ?>" required autocomplete="off" autocapitalize="none" spellcheck="false"><p class="form-text">Huruf kecil, angka, titik, atau garis bawah. Username bersifat permanen dan tidak dapat dipakai ulang.</p></div><div class="mb-3"><label class="form-label" for="staff-role">Peran</label><select class="form-select" id="staff-role" name="role" data-staff-role required><option value="rt" <?php if(old('role')==='rt'): echo 'selected'; endif; ?>>Pengurus RT</option><option value="bendahara" <?php if(old('role')==='bendahara'): echo 'selected'; endif; ?>>Bendahara</option></select></div><div class="mb-3" data-staff-rt><label class="form-label" for="staff-rt">Wilayah RT</label><select class="form-select" id="staff-rt" name="rt_id" required><option value="">Pilih RT</option><?php $__currentLoopData = $rts; $__env->addLoop($__currentLoopData); foreach($__currentLoopData as $rt): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); ?><option value="<?php echo e($rt->id); ?>" <?php if((string)old('rt_id')===(string)$rt->id): echo 'selected'; endif; ?>><?php echo e($rt->label()); ?> · RW 07</option><?php endforeach; $__env->popLoop(); $loop = $__env->getLastLoop(); ?></select><?php if($rts->isEmpty()): ?><p class="form-text">Belum ada RT aktif. Hubungi pengurus untuk memeriksa data RT.</p><?php endif; ?></div><div class="mb-3 d-none" data-staff-rw><label class="form-label" for="staff-rw">Wilayah</label><input class="form-control" id="staff-rw" value="RW 07" readonly></div><p class="form-text mb-0">Sandi awal dibuat acak oleh sistem, ditampilkan satu kali setelah berhasil, dan wajib diganti saat login pertama.</p></div><div class="modal-footer"><button class="btn btn-light" type="button" data-bs-dismiss="modal">Batal</button><button class="btn btn-primary" type="submit" data-busy-label="Membuat…">Buat Akun</button></div></form> <?php echo $__env->renderComponent(); ?>
<?php endif; ?>
<?php if (isset($__attributesOriginal77fb0c0078da91e8a628f9df49588f32)): ?>
<?php $attributes = $__attributesOriginal77fb0c0078da91e8a628f9df49588f32; ?>
<?php unset($__attributesOriginal77fb0c0078da91e8a628f9df49588f32); ?>
<?php endif; ?>
<?php if (isset($__componentOriginal77fb0c0078da91e8a628f9df49588f32)): ?>
<?php $component = $__componentOriginal77fb0c0078da91e8a628f9df49588f32; ?>
<?php unset($__componentOriginal77fb0c0078da91e8a628f9df49588f32); ?>
<?php endif; ?>
<?php if(isset($target)&&($mode??'')==='manage'): ?>
<?php if (isset($component)) { $__componentOriginal77fb0c0078da91e8a628f9df49588f32 = $component; } ?>
<?php if (isset($attributes)) { $__attributesOriginal77fb0c0078da91e8a628f9df49588f32 = $attributes; } ?>
<?php $component = Illuminate\View\AnonymousComponent::resolve(['view' => 'components.rt-modal','data' => ['id' => 'staff-manage','title' => 'Kelola Akun Pengurus','reopen' => true]] + (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag ? $attributes->all() : [])); ?>
<?php $component->withName('rt-modal'); ?>
<?php if ($component->shouldRender()): ?>
<?php $__env->startComponent($component->resolveView(), $component->data()); ?>
<?php if (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag): ?>
<?php $attributes = $attributes->except(\Illuminate\View\AnonymousComponent::ignoredParameterNames()); ?>
<?php endif; ?>
<?php $component->withAttributes(['id' => 'staff-manage','title' => 'Kelola Akun Pengurus','reopen' => true]); ?><form action="<?php echo e(route('admin.accounts.rename',['target'=>$target->id]+$filters+['page'=>$accounts->currentPage()])); ?>" method="post" data-submit-form><?php echo csrf_field(); ?> <?php echo method_field('put'); ?><input type="hidden" name="staff_form" value="rename"><input type="hidden" name="request_key" value="<?php echo e($actionKey); ?>"><div class="modal-body"><?php if (isset($component)) { $__componentOriginalfef1db476c5f057e11245371b0abe955 = $component; } ?>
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
<?php endif; ?><p><span class="staff-badge <?php echo e($target->is_active?'staff-active':'staff-inactive'); ?>"><?php echo e($target->is_active?'Aktif':'Nonaktif'); ?></span></p><div class="mb-3"><label class="form-label" for="staff-edit-name">Nama Lengkap</label><input class="form-control" id="staff-edit-name" name="name" maxlength="150" value="<?php echo e(old('staff_form')==='rename'?old('name',$target->name):$target->name); ?>" required></div><div class="mb-3"><label class="form-label" for="staff-edit-username">Username</label><input class="form-control" id="staff-edit-username" value="<?php echo e($target->username); ?>" readonly></div><div class="mb-3"><label class="form-label" for="staff-edit-role">Peran</label><input class="form-control" id="staff-edit-role" value="<?php echo e($target->role->label()); ?>" readonly></div><div class="mb-3"><label class="form-label" for="staff-edit-region">Wilayah</label><input class="form-control" id="staff-edit-region" value="<?php echo e($target->role===\App\Enums\Role::Treasurer?'RW 07':(($target->rt?->label()??'RT belum ditentukan').' · RW 07')); ?>" readonly></div><p class="form-text">Username, peran, dan wilayah tetap. Pergantian petugas dilakukan dengan menonaktifkan akun lama, lalu membuat akun baru; riwayat tetap milik akun semula.</p><div class="staff-manage-actions"><a class="btn btn-light" href="<?php echo e(route('account.reset.confirm',$target)); ?>">Reset Kata Sandi</a><a class="btn <?php echo e($target->is_active?'btn-danger':'btn-light'); ?>" href="<?php echo e(route('admin.accounts.status',['target'=>$target->id,'operation'=>$target->is_active?'deactivate':'activate']+$filters)); ?>"><?php echo e($target->is_active?'Nonaktifkan Akun':'Aktifkan Akun'); ?></a></div></div><div class="modal-footer"><button class="btn btn-light" type="button" data-bs-dismiss="modal">Batal</button><button class="btn btn-primary" type="submit" data-busy-label="Menyimpan…">Simpan Perubahan</button></div></form> <?php echo $__env->renderComponent(); ?>
<?php endif; ?>
<?php if (isset($__attributesOriginal77fb0c0078da91e8a628f9df49588f32)): ?>
<?php $attributes = $__attributesOriginal77fb0c0078da91e8a628f9df49588f32; ?>
<?php unset($__attributesOriginal77fb0c0078da91e8a628f9df49588f32); ?>
<?php endif; ?>
<?php if (isset($__componentOriginal77fb0c0078da91e8a628f9df49588f32)): ?>
<?php $component = $__componentOriginal77fb0c0078da91e8a628f9df49588f32; ?>
<?php unset($__componentOriginal77fb0c0078da91e8a628f9df49588f32); ?>
<?php endif; ?>
<?php elseif(isset($target)&&($mode??'')==='status'): ?>
<?php if (isset($component)) { $__componentOriginal77fb0c0078da91e8a628f9df49588f32 = $component; } ?>
<?php if (isset($attributes)) { $__attributesOriginal77fb0c0078da91e8a628f9df49588f32 = $attributes; } ?>
<?php $component = Illuminate\View\AnonymousComponent::resolve(['view' => 'components.rt-modal','data' => ['id' => 'staff-status','title' => $activate?'Aktifkan Akun Pengurus?':'Nonaktifkan Akun Pengurus?','reopen' => true]] + (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag ? $attributes->all() : [])); ?>
<?php $component->withName('rt-modal'); ?>
<?php if ($component->shouldRender()): ?>
<?php $__env->startComponent($component->resolveView(), $component->data()); ?>
<?php if (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag): ?>
<?php $attributes = $attributes->except(\Illuminate\View\AnonymousComponent::ignoredParameterNames()); ?>
<?php endif; ?>
<?php $component->withAttributes(['id' => 'staff-status','title' => \Illuminate\View\Compilers\BladeCompiler::sanitizeComponentAttribute($activate?'Aktifkan Akun Pengurus?':'Nonaktifkan Akun Pengurus?'),'reopen' => true]); ?><form action="<?php echo e(route($activate?'admin.accounts.activate':'admin.accounts.deactivate',['target'=>$target->id]+$filters)); ?>" method="post" data-submit-form><?php echo csrf_field(); ?><input type="hidden" name="staff_form" value="status"><input type="hidden" name="request_key" value="<?php echo e($actionKey); ?>"><div class="modal-body"><?php if (isset($component)) { $__componentOriginalfef1db476c5f057e11245371b0abe955 = $component; } ?>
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
<?php endif; ?><p><?php echo e($activate?'Aktifkan kembali':'Nonaktifkan'); ?> akun <strong><?php echo e($target->name); ?></strong> dengan username <strong><?php echo e($target->username); ?></strong>?</p><p><?php echo e($activate?'Batas satu pengurus aktif pada wilayah/peran akan diperiksa kembali. Kewajiban mengganti sandi yang sudah ada tetap berlaku.':'Akses login dihentikan dan seluruh sesi serta remember token dicabut. Riwayat verifikasi, transaksi, dan laporan tetap tersimpan tanpa dipindahkan ke petugas baru.'); ?></p><div class="form-check"><input class="form-check-input" type="checkbox" id="staff-status-confirmed" name="confirmed" value="1" required><label class="form-check-label" for="staff-status-confirmed">Saya telah memeriksa akun sasaran dan mengonfirmasi perubahan status ini.</label></div></div><div class="modal-footer"><button class="btn btn-light" type="button" data-bs-dismiss="modal">Batal</button><button class="btn <?php echo e($activate?'btn-primary':'btn-danger'); ?>" type="submit" data-busy-label="Menyimpan…"><?php echo e($activate?'Ya, Aktifkan':'Ya, Nonaktifkan'); ?></button></div></form> <?php echo $__env->renderComponent(); ?>
<?php endif; ?>
<?php if (isset($__attributesOriginal77fb0c0078da91e8a628f9df49588f32)): ?>
<?php $attributes = $__attributesOriginal77fb0c0078da91e8a628f9df49588f32; ?>
<?php unset($__attributesOriginal77fb0c0078da91e8a628f9df49588f32); ?>
<?php endif; ?>
<?php if (isset($__componentOriginal77fb0c0078da91e8a628f9df49588f32)): ?>
<?php $component = $__componentOriginal77fb0c0078da91e8a628f9df49588f32; ?>
<?php unset($__componentOriginal77fb0c0078da91e8a628f9df49588f32); ?>
<?php endif; ?>
<?php endif; ?>
</div>
<?php $__env->stopSection(); ?>

<?php echo $__env->make('layouts.portal', array_diff_key(get_defined_vars(), ['__data' => 1, '__path' => 1]))->render(); ?><?php /**PATH C:\Users\Risydha Lyna D.A\Downloads\new code SIPURI\sipuri\sipuri\resources\views/admin/staff.blade.php ENDPATH**/ ?>
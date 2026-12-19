<?php
 $defaults=['banner'=>['Lingkungan Asri.'."\n".'Warga Terhubung.','Kenali lingkungan Puri Indah dan akses layanan administrasi warga melalui SIPURI.'],'profil'=>['Mengenal Puri Indah','Puri Indah merupakan lingkungan perumahan di Cikeruh, Jatinangor. Di sini, warga berbagi ruang tinggal, menggunakan fasilitas bersama, dan berkoordinasi dengan pengurus lingkungan.']];
 $saveLabel='Simpan '.$labels[1];$photoRequired=in_array($section,['banner','profil','fasilitas'],true)&&!$record?->imageAvailable();$photoUrl=$record?->imageUrl();
?>
<?php if (isset($component)) { $__componentOriginal77fb0c0078da91e8a628f9df49588f32 = $component; } ?>
<?php if (isset($attributes)) { $__attributesOriginal77fb0c0078da91e8a628f9df49588f32 = $attributes; } ?>
<?php $component = Illuminate\View\AnonymousComponent::resolve(['view' => 'components.rt-modal','data' => ['id' => 'content-editor','title' => ($record||$singleton?'Edit ':'Tambah ').$labels[0],'reopen' => true]] + (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag ? $attributes->all() : [])); ?>
<?php $component->withName('rt-modal'); ?>
<?php if ($component->shouldRender()): ?>
<?php $__env->startComponent($component->resolveView(), $component->data()); ?>
<?php if (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag): ?>
<?php $attributes = $attributes->except(\Illuminate\View\AnonymousComponent::ignoredParameterNames()); ?>
<?php endif; ?>
<?php $component->withAttributes(['id' => 'content-editor','title' => \Illuminate\View\Compilers\BladeCompiler::sanitizeComponentAttribute(($record||$singleton?'Edit ':'Tambah ').$labels[0]),'reopen' => true]); ?><form method="post" action="<?php echo e($record?route('admin.content.update',['section'=>$section,'content'=>$record->id]):route('admin.content.store',['section'=>$section])); ?>" enctype="multipart/form-data" data-submit-form><?php echo csrf_field(); ?> <?php if($record): ?><?php echo method_field('put'); ?><?php endif; ?><input type="hidden" name="request_key" value="<?php echo e($requestKey); ?>"><div class="modal-body"><?php if (isset($component)) { $__componentOriginalfef1db476c5f057e11245371b0abe955 = $component; } ?>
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
<?php endif; ?>
<?php if($singleton&&!$record): ?><p class="form-text">Belum ada konten resmi tersimpan. Teks awal mengikuti tampilan beranda saat ini; unggah foto kawasan yang benar sebelum menyimpan. Ilustrasi referensi tidak otomatis menjadi foto resmi.</p><?php endif; ?>
<div class="mb-3"><label class="form-label" for="content-name"><?php echo e($singleton?($section==='banner'?'Judul Utama':'Judul'):($section==='kuliner'?'Nama Tempat Makan':($section==='pengurus'?'Nama Lengkap':'Nama Fasilitas'))); ?></label><?php if($section==='banner'): ?><textarea class="form-control" id="content-name" name="name" rows="2" maxlength="160" required><?php echo e(old('name',$record?->name??$defaults[$section][0])); ?></textarea><?php else: ?><input class="form-control" id="content-name" name="name" maxlength="<?php echo e($singleton?160:150); ?>" value="<?php echo e(old('name',$record?->name??($defaults[$section][0]??''))); ?>" required><?php endif; ?></div>
<?php if($section==='pengurus'): ?>
<div class="mb-3"><label class="form-label" for="content-job">Jabatan</label><input class="form-control" id="content-job" name="job_title" maxlength="120" value="<?php echo e(old('job_title',$record?->job_title)); ?>" required></div><div class="mb-3"><label class="form-label" for="content-area">Tingkat Wilayah</label><select class="form-select" id="content-area" name="area_level" data-content-area required><option value="RW" <?php if(old('area_level',$record?->area_level)==='RW'): echo 'selected'; endif; ?>>RW</option><option value="RT" <?php if(old('area_level',$record?->area_level)==='RT'): echo 'selected'; endif; ?>>RT</option></select></div><div class="mb-3"><label class="form-label" for="content-rw">RW</label><input class="form-control" id="content-rw" value="07" readonly></div><div class="mb-3" data-content-rt><label class="form-label" for="content-rt">RT</label><select class="form-select" name="rt_id" id="content-rt"><option value="">Pilih RT</option><?php $__currentLoopData = $rts; $__env->addLoop($__currentLoopData); foreach($__currentLoopData as $rt): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); ?><option value="<?php echo e($rt->id); ?>" <?php if((string)old('rt_id',$record?->rt_id)===(string)$rt->id): echo 'selected'; endif; ?>><?php echo e($rt->label()); ?></option><?php endforeach; $__env->popLoop(); $loop = $__env->getLastLoop(); ?></select></div>
<?php else: ?><div class="mb-3"><label class="form-label" for="content-description"><?php echo e($section==='profil'?'Deskripsi Profil':($section==='banner'?'Deskripsi Singkat':'Keterangan')); ?></label><textarea class="form-control" id="content-description" name="description" rows="<?php echo e($section==='profil'?6:3); ?>" maxlength="<?php echo e(match($section){'profil'=>5000,'fasilitas'=>1500,default=>500}); ?>" required><?php echo e(old('description',$record?->description??($defaults[$section][1]??''))); ?></textarea><p class="form-text">Gunakan teks biasa tanpa HTML. Paragraf dan baris baru tetap ditampilkan.</p></div><?php endif; ?>
<?php if($section==='kuliner'): ?><div class="row g-3 mb-3"><div class="col-sm-6"><label class="form-label" for="content-block">Blok</label><input class="form-control" id="content-block" name="block" placeholder="Contoh: A2" value="<?php echo e(old('block',$record?->block)); ?>" pattern="[A-Za-z][0-9]+" maxlength="100" required><p class="form-text"><?php echo e(\App\Support\HouseAddress::BLOCK_HELP); ?></p></div><div class="col-sm-6"><label class="form-label" for="content-number">Nomor</label><input class="form-control" id="content-number" name="house_number" placeholder="Contoh: 12" value="<?php echo e(old('house_number',$record?->house_number)); ?>" inputmode="numeric" pattern="[0-9]+" maxlength="30" required></div><div class="col-sm-6"><label class="form-label" for="content-open">Jam Buka</label><input class="form-control" id="content-open" name="opens_at" type="time" value="<?php echo e(old('opens_at',$record?->opens_at)); ?>" required></div><div class="col-sm-6"><label class="form-label" for="content-close">Jam Tutup</label><input class="form-control" id="content-close" name="closes_at" type="time" value="<?php echo e(old('closes_at',$record?->closes_at)); ?>" required></div></div><p class="form-text">Format 24 jam. Jika jam tutup lebih awal dari jam buka, ditampilkan sebagai tutup hari berikutnya.</p><?php endif; ?>
<?php if(in_array($section,['fasilitas','kuliner'])): ?><div class="mb-3"><label class="form-label" for="maps-url">Tautan Google Maps</label><input class="form-control" id="maps-url" name="maps_url" type="url" maxlength="2048" value="<?php echo e(old('maps_url',$record?->maps_url)); ?>"><p class="form-text">Tautan HTTPS Google Maps resmi, termasuk maps.app.goo.gl.</p></div><?php endif; ?>
<?php if($section==='fasilitas'): ?>
<?php ($facilityTimes=$record?->facilityHours()??[null,null]); ?>
<div class="row g-3 mb-3"><div class="col-sm-6"><label class="form-label" for="facility-open">Jam Buka</label><input class="form-control <?php $__errorArgs = ['opens_at'];
$__bag = $errors->getBag($__errorArgs[1] ?? 'default');
if ($__bag->has($__errorArgs[0])) :
if (isset($message)) { $__messageOriginal = $message; }
$message = $__bag->first($__errorArgs[0]); ?> is-invalid <?php unset($message);
if (isset($__messageOriginal)) { $message = $__messageOriginal; }
endif;
unset($__errorArgs, $__bag); ?>" id="facility-open" name="opens_at" type="time" step="60" value="<?php echo e(old('opens_at',$facilityTimes[0])); ?>"><?php $__errorArgs = ['opens_at'];
$__bag = $errors->getBag($__errorArgs[1] ?? 'default');
if ($__bag->has($__errorArgs[0])) :
if (isset($message)) { $__messageOriginal = $message; }
$message = $__bag->first($__errorArgs[0]); ?><div class="field-error"><?php echo e($message); ?></div><?php unset($message);
if (isset($__messageOriginal)) { $message = $__messageOriginal; }
endif;
unset($__errorArgs, $__bag); ?></div><div class="col-sm-6"><label class="form-label" for="facility-close">Jam Tutup</label><input class="form-control <?php $__errorArgs = ['closes_at'];
$__bag = $errors->getBag($__errorArgs[1] ?? 'default');
if ($__bag->has($__errorArgs[0])) :
if (isset($message)) { $__messageOriginal = $message; }
$message = $__bag->first($__errorArgs[0]); ?> is-invalid <?php unset($message);
if (isset($__messageOriginal)) { $message = $__messageOriginal; }
endif;
unset($__errorArgs, $__bag); ?>" id="facility-close" name="closes_at" type="time" step="60" value="<?php echo e(old('closes_at',$facilityTimes[1])); ?>"><?php $__errorArgs = ['closes_at'];
$__bag = $errors->getBag($__errorArgs[1] ?? 'default');
if ($__bag->has($__errorArgs[0])) :
if (isset($message)) { $__messageOriginal = $message; }
$message = $__bag->first($__errorArgs[0]); ?><div class="field-error"><?php echo e($message); ?></div><?php unset($message);
if (isset($__messageOriginal)) { $message = $__messageOriginal; }
endif;
unset($__errorArgs, $__bag); ?></div></div>
<div class="mb-3"><label class="form-label" for="facility-schedule">Jadwal Khusus (Opsional)</label><textarea class="form-control" id="facility-schedule" name="schedule" maxlength="1000"><?php echo e(old('schedule',$record?->facilityScheduleNote())); ?></textarea><p class="form-text">Isi kedua jam untuk jadwal harian. Gunakan jadwal khusus untuk kegiatan berkala.</p></div><?php endif; ?>
<?php if($section==='kuliner'&&$record): ?><a class="btn btn-light mb-3" href="<?php echo e(route('admin.menus.index',$record)); ?>">Kelola Menu Usaha</a><?php elseif($section==='kuliner'): ?><p>Simpan usaha terlebih dahulu untuk menambahkan menu.</p><?php endif; ?>
<div class="mb-3"><label class="form-label" for="content-photo"><?php echo e(match($section){'banner'=>'Foto Utama','profil'=>'Foto Pengenalan Kawasan','fasilitas'=>'Foto Fasilitas',default=>'Foto (Opsional)'}); ?></label><div class="content-preview"><img data-content-preview data-original-src="<?php echo e($photoUrl); ?>" <?php if($photoUrl): ?> src="<?php echo e($photoUrl); ?>" <?php else: ?> hidden <?php endif; ?> alt="Pratinjau foto konten"><div data-content-placeholder <?php if($photoUrl): ?> hidden <?php endif; ?>><?php if (isset($component)) { $__componentOriginal3fe03fbe6817e10837568769285deafc = $component; } ?>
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
<?php endif; ?><span>Belum ada foto tersimpan</span></div></div><input class="form-control mt-3" id="content-photo" name="photo" type="file" data-content-photo accept=".jpg,.jpeg,.png,.webp" <?php if($photoRequired): echo 'required'; endif; ?>><p class="form-text">JPG/JPEG/PNG/WebP maksimal 5 MB. <?php echo e($photoRequired?'Foto wajib karena foto tersimpan belum tersedia.':'Foto lama tetap digunakan bila tidak diganti.'); ?> Setelah kegagalan penyimpanan, pilih ulang berkas foto.</p><p class="text-danger small" data-content-photo-error role="alert"></p></div>
<?php if (! ($singleton)): ?><input type="hidden" name="is_visible" value="0"><div class="form-check"><input class="form-check-input" type="checkbox" id="content-visible" name="is_visible" value="1" <?php if((bool)old('is_visible',$record?->is_visible??true)): echo 'checked'; endif; ?>><label class="form-check-label" for="content-visible">Tampilkan di beranda</label></div><?php endif; ?>
</div><div class="modal-footer"><button class="btn btn-light" type="button" data-bs-dismiss="modal">Batal</button><button class="btn btn-primary" type="submit" data-busy-label="Menyimpan…"><?php echo e($saveLabel); ?></button></div></form> <?php echo $__env->renderComponent(); ?>
<?php endif; ?>
<?php if (isset($__attributesOriginal77fb0c0078da91e8a628f9df49588f32)): ?>
<?php $attributes = $__attributesOriginal77fb0c0078da91e8a628f9df49588f32; ?>
<?php unset($__attributesOriginal77fb0c0078da91e8a628f9df49588f32); ?>
<?php endif; ?>
<?php if (isset($__componentOriginal77fb0c0078da91e8a628f9df49588f32)): ?>
<?php $component = $__componentOriginal77fb0c0078da91e8a628f9df49588f32; ?>
<?php unset($__componentOriginal77fb0c0078da91e8a628f9df49588f32); ?>
<?php endif; ?>
<?php /**PATH C:\Users\Risydha Lyna D.A\Downloads\new code SIPURI\sipuri\sipuri\resources\views/content/form.blade.php ENDPATH**/ ?>
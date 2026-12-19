<?php $attributes ??= new \Illuminate\View\ComponentAttributeBag;

$__newAttributes = [];
$__propNames = \Illuminate\View\ComponentAttributeBag::extractPropNames((['summary', 'layout' => 'cards']));

foreach ($attributes->all() as $__key => $__value) {
    if (in_array($__key, $__propNames)) {
        $$__key = $$__key ?? $__value;
    } else {
        $__newAttributes[$__key] = $__value;
    }
}

$attributes = new \Illuminate\View\ComponentAttributeBag($__newAttributes);

unset($__propNames);
unset($__newAttributes);

foreach (array_filter((['summary', 'layout' => 'cards']), 'is_string', ARRAY_FILTER_USE_KEY) as $__key => $__value) {
    $$__key = $$__key ?? $__value;
}

$__defined_vars = get_defined_vars();

foreach ($attributes->all() as $__key => $__value) {
    if (array_key_exists($__key, $__defined_vars)) unset($$__key);
}

unset($__defined_vars, $__key, $__value); ?>
<?php if($layout === 'statement'): ?>
<section class="billing-overview" aria-labelledby="billing-overview-title">
    <header class="billing-overview-header"><h2 id="billing-overview-title">Ringkasan Tagihan</h2></header>
    <div class="billing-overview-body">
        <div class="billing-overview-total">
            <p class="billing-overview-label">Total Belum Lunas</p>
            <strong class="billing-overview-amount"><?php echo e(\App\Support\Dues::money($summary['pending']['amount'] + $summary['followup']['amount'])); ?></strong>
            <p class="billing-overview-count"><?php echo e($summary['pending']['count'] + $summary['followup']['count']); ?> tagihan belum lunas</p>
        </div>
        <dl class="billing-status-list">
            <?php $__currentLoopData = ['paid' => ['Tagihan Lunas', 'Pembayaran iuran terverifikasi.', 'check'], 'pending' => ['Menunggu Verifikasi', 'Belum menjadi penerimaan kas.', 'clock'], 'followup' => ['Perlu Tindak Lanjut', 'Belum mengirim bukti atau bukti ditolak.', 'info']]; $__env->addLoop($__currentLoopData); foreach($__currentLoopData as $key => [$title, $description, $icon]): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); ?>
            <div class="billing-status-row billing-status-<?php echo e($key); ?>">
                <dt><?php if (isset($component)) { $__componentOriginal3fe03fbe6817e10837568769285deafc = $component; } ?>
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
<?php endif; ?><span><span class="billing-status-title"><?php echo e($title); ?></span><span class="billing-status-description"><?php echo e($description); ?></span></span></dt>
                <dd><span class="billing-status-count"><?php echo e($summary[$key]['count']); ?> tagihan</span><strong><?php echo e(\App\Support\Dues::money($summary[$key]['amount'])); ?></strong></dd>
            </div>
            <?php endforeach; $__env->popLoop(); $loop = $__env->getLastLoop(); ?>
        </dl>
    </div>
    <p class="billing-overview-note">Tagihan yang menunggu verifikasi tetap Belum Lunas hingga diterima Bendahara.</p>
</section>
<?php else: ?>
<div class="row g-3 mb-4"><?php $__currentLoopData = ['paid'=>['Tagihan Lunas','Pembayaran iuran terverifikasi.'],'pending'=>['Menunggu Verifikasi','Belum menjadi penerimaan kas.'],'followup'=>['Perlu Tindak Lanjut','Belum mengirim bukti atau bukti ditolak.']]; $__env->addLoop($__currentLoopData); foreach($__currentLoopData as $key=>[$title,$description]): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); ?><div class="col-lg-4"><section class="rt-card finance-stat finance-stat-<?php echo e($key); ?>"><h2><?php if (isset($component)) { $__componentOriginal3fe03fbe6817e10837568769285deafc = $component; } ?>
<?php if (isset($attributes)) { $__attributesOriginal3fe03fbe6817e10837568769285deafc = $attributes; } ?>
<?php $component = Illuminate\View\AnonymousComponent::resolve(['view' => 'components.login-icon','data' => ['name' => ['paid'=>'check','pending'=>'clock','followup'=>'info'][$key]]] + (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag ? $attributes->all() : [])); ?>
<?php $component->withName('login-icon'); ?>
<?php if ($component->shouldRender()): ?>
<?php $__env->startComponent($component->resolveView(), $component->data()); ?>
<?php if (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag): ?>
<?php $attributes = $attributes->except(\Illuminate\View\AnonymousComponent::ignoredParameterNames()); ?>
<?php endif; ?>
<?php $component->withAttributes(['name' => \Illuminate\View\Compilers\BladeCompiler::sanitizeComponentAttribute(['paid'=>'check','pending'=>'clock','followup'=>'info'][$key])]); ?>
<?php echo $__env->renderComponent(); ?>
<?php endif; ?>
<?php if (isset($__attributesOriginal3fe03fbe6817e10837568769285deafc)): ?>
<?php $attributes = $__attributesOriginal3fe03fbe6817e10837568769285deafc; ?>
<?php unset($__attributesOriginal3fe03fbe6817e10837568769285deafc); ?>
<?php endif; ?>
<?php if (isset($__componentOriginal3fe03fbe6817e10837568769285deafc)): ?>
<?php $component = $__componentOriginal3fe03fbe6817e10837568769285deafc; ?>
<?php unset($__componentOriginal3fe03fbe6817e10837568769285deafc); ?>
<?php endif; ?> <?php echo e($title); ?></h2><strong><?php echo e($summary[$key]['count']); ?> tagihan</strong><b><?php echo e(\App\Support\Dues::money($summary[$key]['amount'])); ?></b><p><?php echo e($description); ?></p></section></div><?php endforeach; $__env->popLoop(); $loop = $__env->getLastLoop(); ?></div>
<?php endif; ?>
<?php /**PATH C:\Users\Risydha Lyna D.A\Downloads\new code SIPURI\sipuri\sipuri\resources\views/components/dues-summary.blade.php ENDPATH**/ ?>
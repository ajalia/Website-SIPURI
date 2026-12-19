<section class="rt-card finance-invoice-list"><div class="finance-card-heading"><h2>Daftar Tagihan Iuran Bulanan</h2></div><table class="table rt-table align-middle mb-0"><thead><tr><th>Periode</th><th>Nominal</th><th>Jatuh Tempo</th><th>Status</th><th>Aksi</th></tr></thead><tbody><?php $__empty_1 = true; $__currentLoopData = $invoices; $__env->addLoop($__currentLoopData); foreach($__currentLoopData as $invoice): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); $__empty_1 = false; ?><tr><td data-label="Periode"><?php echo e($invoice->period->label); ?></td><td data-label="Nominal"><strong><?php echo e(\App\Support\Dues::money($invoice->amount)); ?></strong></td><td data-label="Jatuh Tempo"><?php echo e($invoice->due_date->format('d/m/Y')); ?></td><td data-label="Status"><?php if (isset($component)) { $__componentOriginalb6ded83c2dbb3b79b469b8de66f060a6 = $component; } ?>
<?php if (isset($attributes)) { $__attributesOriginalb6ded83c2dbb3b79b469b8de66f060a6 = $attributes; } ?>
<?php $component = Illuminate\View\AnonymousComponent::resolve(['view' => 'components.payment-status','data' => ['status' => $invoice->status]] + (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag ? $attributes->all() : [])); ?>
<?php $component->withName('payment-status'); ?>
<?php if ($component->shouldRender()): ?>
<?php $__env->startComponent($component->resolveView(), $component->data()); ?>
<?php if (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag): ?>
<?php $attributes = $attributes->except(\Illuminate\View\AnonymousComponent::ignoredParameterNames()); ?>
<?php endif; ?>
<?php $component->withAttributes(['status' => \Illuminate\View\Compilers\BladeCompiler::sanitizeComponentAttribute($invoice->status)]); ?>
<?php echo $__env->renderComponent(); ?>
<?php endif; ?>
<?php if (isset($__attributesOriginalb6ded83c2dbb3b79b469b8de66f060a6)): ?>
<?php $attributes = $__attributesOriginalb6ded83c2dbb3b79b469b8de66f060a6; ?>
<?php unset($__attributesOriginalb6ded83c2dbb3b79b469b8de66f060a6); ?>
<?php endif; ?>
<?php if (isset($__componentOriginalb6ded83c2dbb3b79b469b8de66f060a6)): ?>
<?php $component = $__componentOriginalb6ded83c2dbb3b79b469b8de66f060a6; ?>
<?php unset($__componentOriginalb6ded83c2dbb3b79b469b8de66f060a6); ?>
<?php endif; ?><?php if($invoice->latestSubmission): ?><div class="mt-2"><?php if (isset($component)) { $__componentOriginalb6ded83c2dbb3b79b469b8de66f060a6 = $component; } ?>
<?php if (isset($attributes)) { $__attributesOriginalb6ded83c2dbb3b79b469b8de66f060a6 = $attributes; } ?>
<?php $component = Illuminate\View\AnonymousComponent::resolve(['view' => 'components.payment-status','data' => ['status' => $invoice->latestSubmission->status]] + (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag ? $attributes->all() : [])); ?>
<?php $component->withName('payment-status'); ?>
<?php if ($component->shouldRender()): ?>
<?php $__env->startComponent($component->resolveView(), $component->data()); ?>
<?php if (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag): ?>
<?php $attributes = $attributes->except(\Illuminate\View\AnonymousComponent::ignoredParameterNames()); ?>
<?php endif; ?>
<?php $component->withAttributes(['status' => \Illuminate\View\Compilers\BladeCompiler::sanitizeComponentAttribute($invoice->latestSubmission->status)]); ?>
<?php echo $__env->renderComponent(); ?>
<?php endif; ?>
<?php if (isset($__attributesOriginalb6ded83c2dbb3b79b469b8de66f060a6)): ?>
<?php $attributes = $__attributesOriginalb6ded83c2dbb3b79b469b8de66f060a6; ?>
<?php unset($__attributesOriginalb6ded83c2dbb3b79b469b8de66f060a6); ?>
<?php endif; ?>
<?php if (isset($__componentOriginalb6ded83c2dbb3b79b469b8de66f060a6)): ?>
<?php $component = $__componentOriginalb6ded83c2dbb3b79b469b8de66f060a6; ?>
<?php unset($__componentOriginalb6ded83c2dbb3b79b469b8de66f060a6); ?>
<?php endif; ?></div><?php else: ?><small class="d-block mt-2">Belum mengirim bukti</small><?php endif; ?></td><td data-label="Aksi"><a class="btn <?php echo e($invoice->latestSubmission?'btn-light':'btn-primary'); ?>" href="<?php echo e($invoice->action_url); ?>"><?php echo e($invoice->action_label); ?> <span aria-hidden="true">→</span></a></td></tr><?php endforeach; $__env->popLoop(); $loop = $__env->getLastLoop(); if ($__empty_1): ?><tr><td class="rt-empty" colspan="5"><div class="rt-empty-stack"><?php if (isset($component)) { $__componentOriginal3fe03fbe6817e10837568769285deafc = $component; } ?>
<?php if (isset($attributes)) { $__attributesOriginal3fe03fbe6817e10837568769285deafc = $attributes; } ?>
<?php $component = Illuminate\View\AnonymousComponent::resolve(['view' => 'components.login-icon','data' => ['name' => 'receipt']] + (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag ? $attributes->all() : [])); ?>
<?php $component->withName('login-icon'); ?>
<?php if ($component->shouldRender()): ?>
<?php $__env->startComponent($component->resolveView(), $component->data()); ?>
<?php if (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag): ?>
<?php $attributes = $attributes->except(\Illuminate\View\AnonymousComponent::ignoredParameterNames()); ?>
<?php endif; ?>
<?php $component->withAttributes(['name' => 'receipt']); ?>
<?php echo $__env->renderComponent(); ?>
<?php endif; ?>
<?php if (isset($__attributesOriginal3fe03fbe6817e10837568769285deafc)): ?>
<?php $attributes = $__attributesOriginal3fe03fbe6817e10837568769285deafc; ?>
<?php unset($__attributesOriginal3fe03fbe6817e10837568769285deafc); ?>
<?php endif; ?>
<?php if (isset($__componentOriginal3fe03fbe6817e10837568769285deafc)): ?>
<?php $component = $__componentOriginal3fe03fbe6817e10837568769285deafc; ?>
<?php unset($__componentOriginal3fe03fbe6817e10837568769285deafc); ?>
<?php endif; ?><h2>Belum Ada Tagihan yang Sesuai</h2><p>Tagihan akan tampil setelah diterbitkan Bendahara. Periksa juga filter periode Anda.</p></div></td></tr><?php endif; ?></tbody></table><?php if($invoices instanceof \Illuminate\Contracts\Pagination\Paginator): ?><div class="rt-pagination"><?php echo e($invoices->links()); ?></div><?php endif; ?></section>
<?php /**PATH C:\Users\Risydha Lyna D.A\Downloads\new code SIPURI\sipuri\sipuri\resources\views/billing/resident-table.blade.php ENDPATH**/ ?>
@if(!auth()->check() || auth()->user()->role === \App\Enums\Role::Resident)
@unless(request()->routeIs('chat.*', '*.print', '*.printCash', '*.printResident'))
<a class="sipuri-chat-bubble" href="{{ route('chat.index') }}" aria-label="Buka chat Asisten SIPURI" title="Chat dengan Asisten SIPURI">
    <span class="sipuri-chat-bubble-label">Butuh bantuan?</span>
    <span class="sipuri-chat-bubble-icon"><x-chat-icon width="28" height="28"/></span>
</a>
@endunless

@endif

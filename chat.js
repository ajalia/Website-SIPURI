(() => {
    'use strict';

    const chat = document.querySelector('[data-sipuri-chat]');
    if (!chat) return;

    const form = chat.querySelector('[data-chat-form]');
    const input = form.querySelector('[name="message"]');
    const send = form.querySelector('button');
    const log = chat.querySelector('.chat-messages');
    const status = chat.querySelector('[data-chat-status]');
    const topics = [...chat.querySelectorAll('[data-chat-topic]')];
    let busy = false;

    function appendMessage(speaker, message, links = []) {
        const article = document.createElement('article');
        article.className = `chat-message chat-message-${speaker}`;
        const label = document.createElement('span');
        label.className = 'chat-speaker';
        label.textContent = speaker === 'user' ? 'Anda' : 'Asisten SIPURI';
        const body = document.createElement('p');
        body.textContent = message;
        article.append(label, body);
        for (const link of links) {
            const url = new URL(link.url, window.location.href);
            if (url.origin !== window.location.origin) continue;
            const anchor = document.createElement('a');
            anchor.href = url.href;
            anchor.textContent = link.label;
            article.append(anchor);
        }
        log.append(article);
        log.scrollTop = log.scrollHeight;
    }

    function updateControls() {
        send.disabled = busy || !input.value.trim();
        input.disabled = busy;
        topics.forEach(topic => { topic.disabled = busy; });
        form.setAttribute('aria-busy', String(busy));
    }

    async function submit(message) {
        if (busy || !message) return;
        if (message.length > 1000) {
            status.textContent = 'Pertanyaan maksimal 1.000 karakter.';
            status.dataset.error = 'true';
            return;
        }
        busy = true;
        updateControls();
        status.textContent = 'Asisten sedang menyiapkan jawaban…';
        status.dataset.error = 'false';
        appendMessage('user', message);
        const controller = new AbortController();
        const timeout = window.setTimeout(() => controller.abort(), 20000);

        try {
            const response = await fetch(chat.dataset.endpoint, {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json',
                    'Accept': 'application/json',
                    'X-CSRF-TOKEN': document.querySelector('meta[name="csrf-token"]').content,
                },
                credentials: 'same-origin',
                body: JSON.stringify({ message }),
                signal: controller.signal,
            });
            if (!response.ok) {
                if (response.status === 429) throw new Error('Batas pengiriman pesan telah tercapai. Silakan tunggu satu menit sebelum mencoba kembali.');
                if (response.status === 419) throw new Error('Sesi halaman telah berakhir. Silakan muat ulang halaman dan coba kembali.');
                throw new Error('Mohon maaf, pesan belum dapat diproses. Silakan coba kembali beberapa saat lagi.');
            }
            const answer = await response.json();
            if (typeof answer.message !== 'string' || !Array.isArray(answer.links)) throw new Error('Mohon maaf, jawaban belum tersedia. Silakan coba kembali.');
            appendMessage('assistant', answer.message, answer.links);
            input.value = '';
            status.textContent = '';
        } catch (error) {
            input.value = message;
            status.dataset.error = 'true';
            status.textContent = error.name === 'AbortError'
                ? 'Waktu tunggu koneksi telah berakhir. Pertanyaan Anda tetap tersedia untuk dikirim ulang.'
                : error instanceof TypeError
                    ? 'Koneksi terputus. Silakan periksa koneksi internet dan kirim ulang pertanyaan Anda.'
                    : error.message;
        } finally {
            window.clearTimeout(timeout);
            busy = false;
            updateControls();
            input.focus({ preventScroll: true });
        }
    }

    form.addEventListener('submit', event => {
        event.preventDefault();
        submit(input.value.trim());
    });
    input.addEventListener('input', updateControls);
    input.addEventListener('keydown', event => {
        if (event.key === 'Enter' && !event.shiftKey && !event.isComposing) {
            event.preventDefault();
            form.requestSubmit();
        }
    });
    topics.forEach(topic => topic.addEventListener('click', () => submit(topic.dataset.chatTopic)));
    updateControls();
})();

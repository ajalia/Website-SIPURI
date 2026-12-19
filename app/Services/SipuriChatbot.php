<?php

namespace App\Services;

use App\Enums\Role;

class SipuriChatbot
{
    public function suggestions(?Role $financialRole = null): array
    {
        $topics = ['Bagaimana cara mendaftar?', 'Lupa username', 'Lupa kata sandi', 'Status pendaftaran', 'Fasilitas Puri Indah', 'Hubungi pengurus'];
        if (in_array($financialRole, [Role::Resident, Role::Admin], true)) {
            $topics[] = $financialRole === Role::Admin ? 'Panduan keuangan' : 'Cara membayar iuran';
            $topics[] = 'Laporan keuangan';
        }

        return $topics;
    }

    public function answer(string $message, ?Role $financialRole = null): array
    {
        $text = mb_strtolower(trim($message));

        // Reject unrelated requests before general words such as "makanan" can match.
        if (preg_match('~\b(resep|memasak|cara masak|cuaca|horoskop|ramalan|politik|sepak bola)\b|\b(bikin|membuat|masak)\b.*\b(nasi|goreng|kue|makanan|masakan)\b~u', $text)) {
            return $this->outOfScope();
        }

        if (preg_match('~\b(nik|ktp|data pribadi|nomor telepon|nomor hp|kata sandi warga|password warga)\b~u', $text)) {
            return $this->reply('Mohon maaf, chatbot tidak dapat menampilkan data pribadi atau kredensial pengguna. Untuk keperluan administrasi Kompleks Puri Indah, silakan gunakan layanan resmi sesuai hak akses Anda atau hubungi pengurus yang berwenang.');
        }

        // Guard financial intents before public topics, including mixed questions.
        if (preg_match('~\b(keuangan|kas|saldo|rekening|transaksi|tagihan|iuran|tunggakan|nominal|jatuh tempo|bayar|membayar|pembayaran|transfer|lunas)\b~u', $text)) {
            return $this->financeAnswer($text, $financialRole);
        }

        $topics = [
            ['~\b(lupa|cari|menemukan|pemulihan)\b.*\b(username|nama pengguna)\b|\b(username|nama pengguna)\b.*\b(lupa|cari|pemulihan)\b~u',
                'Untuk menemukan username akun Warga, silakan pilih Lupa Username dan masukkan email yang terdaftar. Username akan ditampilkan langsung di portal tanpa perlu membuka email. Jika Anda juga lupa kata sandi, gunakan Lupa Kata Sandi untuk menerima tautan pembaruan melalui email.', 'Temukan Username', 'username.help'],
            ['~\b(lupa|reset|pulihkan|pemulihan)\b.*\b(sandi|password|akun)\b|\b(sandi|password)\b.*\b(lupa|reset)\b~u',
                'Untuk akun Warga, silakan pilih Lupa kata sandi dan masukkan email yang terdaftar pada akun Anda. SIPURI akan mengirim tautan untuk membuat kata sandi baru yang berlaku satu kali selama 60 menit. Anda tidak perlu memverifikasi email terlebih dahulu atau melapor ke RT. Setelah berhasil menyimpan kata sandi baru melalui tautan tersebut, kepemilikan email juga dikonfirmasi. Login tetap menggunakan username. Pengurus RT dan Bendahara dapat menghubungi Admin untuk pemulihan akun.', 'Panduan pemulihan akun', 'password.help'],
            ['~\b(ganti|ubah)\b.*\b(sandi|password)\b~u',
                'Silakan masuk, kemudian buka menu akun dan pilih Pengaturan Akun. Masukkan kata sandi saat ini, kata sandi baru, dan konfirmasinya. Kata sandi baru minimal 8 karakter serta memuat huruf besar, huruf kecil, dan angka.', 'Buka portal', 'dashboard'],
            ['~\b(daftar|pendaftaran|registrasi)\b.*\b(tolak|ditolak|perbaiki|perbaikan)\b|\b(tolak|ditolak)\b.*\b(daftar|pendaftaran|registrasi)\b~u',
                'Silakan masuk ke akun Warga dan periksa alasan penolakan pada Status Pendaftaran. Pilih Perbaiki Pendaftaran, sesuaikan data yang diminta, kemudian ajukan kembali untuk diperiksa oleh pengurus RT.', 'Lihat status pendaftaran', 'registration.status'],
            ['~\b(status|menunggu|pending|verifikasi|disetujui)\b.*\b(daftar|pendaftaran|registrasi|akun)\b|\b(daftar|pendaftaran|registrasi)\b.*\b(status|menunggu|pending|verifikasi|disetujui)\b~u',
                'Pendaftaran Warga diperiksa oleh pengurus RT sesuai wilayah. Silakan masuk ke akun Anda untuk melihat status terbaru. Apabila masih menunggu, Anda dapat menghubungi pengurus RT setempat. Layanan Warga tersedia setelah pendaftaran disetujui.', 'Lihat status pendaftaran', 'registration.status'],
            ['~\b(daftar|mendaftar|pendaftaran|registrasi)\b~u',
                'Silakan pilih Daftar sebagai Warga, kemudian isi nama, email yang dapat Anda akses, username, RT, blok, nomor rumah, dan kata sandi. Konfirmasikan kepemilikan email melalui tautan yang dikirim SIPURI. Pengurus RT tetap akan memeriksa pendaftaran Anda. Login menggunakan username dan kata sandi.', 'Daftar sebagai Warga', 'register'],
            ['~\b(alamat|pindah|blok|nomor rumah)\b~u',
                'Untuk koreksi alamat atau pencatatan pindah rumah di Kompleks Puri Indah, silakan hubungi pengurus RT setempat agar data diperiksa dan diperbarui. Apabila pendaftaran ditolak karena alamat, gunakan Perbaiki Pendaftaran pada halaman status.', 'Lihat pengurus lingkungan', 'home', 'pengurus'],
            ['~\b(fasilitas|sarana|taman|lapangan|balai)\b~u',
                'Informasi fasilitas Kompleks Puri Indah tersedia pada bagian Fasilitas di beranda SIPURI. Silakan periksa deskripsi, jadwal, dan lokasi yang tercantum. Untuk penggunaan fasilitas, mohon konfirmasikan kepada pengurus lingkungan.', 'Lihat fasilitas', 'home', 'fasilitas'],
            ['~\b(kuliner|warung)\b|\b(tempat|daftar|lokasi|jam)\b.*\b(makan|usaha)\b|\b(menu|makanan|makan|usaha)\b.*\b(puri|sipuri|lingkungan|warga)\b|\b(puri|sipuri|lingkungan|warga)\b.*\b(menu|makanan|makan|usaha)\b~u',
                'Informasi usaha kuliner di Kompleks Puri Indah tersedia pada bagian Kuliner di beranda SIPURI. Silakan pilih usaha untuk melihat keterangan, alamat, jam operasional, dan foto menu yang tersedia.', 'Lihat kuliner Puri Indah', 'home', 'kuliner'],
            ['~\b(pengurus|kontak|hubungi|bantuan|admin|bendahara|rt|rw)\b~u',
                'Profil pengurus Kompleks Puri Indah tersedia di beranda SIPURI. Untuk pendaftaran, administrasi Warga, dan alamat, silakan hubungi pengurus RT setempat. Pemulihan akun Pengurus RT dan Bendahara dibantu oleh Admin.', 'Lihat pengurus lingkungan', 'home', 'pengurus'],
            ['~\b(masuk|login|log in)\b~u',
                'Silakan pilih Masuk, kemudian isi username dan kata sandi akun SIPURI Anda. Apabila menggunakan sandi sementara, Anda wajib menggantinya saat pertama masuk. Jika lupa kata sandi, pilih Lupa kata sandi pada halaman masuk.', 'Masuk ke SIPURI', 'login'],
            ['~^(halo|hai|hi|hello|assalamualaikum|selamat (pagi|siang|sore|malam))[!,.\s]*$~u',
                'Selamat datang. Saya Asisten SIPURI, penyedia panduan otomatis untuk layanan dan informasi Kompleks Puri Indah. Silakan sampaikan pertanyaan Anda mengenai pendaftaran, akun, fasilitas, atau pengurus lingkungan.'],
            ['~^(terima kasih|makasih|terimakasih)[!,.\s]*$~u',
                'Sama-sama. Apabila Anda memerlukan panduan lain mengenai layanan Kompleks Puri Indah, silakan sampaikan pertanyaan Anda.'],
            ['~^(apa( itu)?|tentang|jelaskan)?\s*(sipuri|chatbot|asisten)( itu)?[?!.\s]*$~u',
                'SIPURI merupakan portal informasi dan layanan Warga Kompleks Puri Indah Jatinangor. Asisten SIPURI menyediakan panduan otomatis dalam lingkup tersebut. Chatbot tidak menampilkan data pribadi atau rincian keuangan; akses layanan tetap mengikuti kewenangan akun Anda.'],
        ];

        foreach ($topics as $topic) {
            if (preg_match($topic[0], $text)) {
                return $this->reply($topic[1], $topic[2] ?? null, $topic[3] ?? null, $topic[4] ?? null);
            }
        }

        return $this->outOfScope();
    }

    private function financeAnswer(string $text, ?Role $role): array
    {
        if (! in_array($role, [Role::Resident, Role::Admin], true)) {
            return $this->reply('Mohon maaf, panduan dan akses informasi keuangan melalui chatbot hanya tersedia bagi Warga yang telah diverifikasi serta Admin yang sudah masuk dengan akun aktif. Silakan masuk menggunakan akun yang berwenang. Untuk menjaga kerahasiaan, chatbot tidak menampilkan saldo, nomor rekening, rincian tagihan, atau data transaksi.', 'Masuk ke SIPURI', 'login');
        }

        if ($role === Role::Admin) {
            return $this->reply('Sebagai Admin, Anda dapat meninjau dan menerbitkan laporan melalui menu Penerbitan Laporan. Untuk menjaga kerahasiaan, saldo, rekening, rincian tagihan, dan transaksi hanya dapat diperiksa melalui layanan portal sesuai hak akses akun Anda. Chatbot menyediakan panduan umum dan tidak menampilkan rincian keuangan.', 'Buka Penerbitan Laporan', 'admin.reports');
        }

        if (preg_match('~\b(saldo|rekening|nominal|transaksi)\b|\b(berapa|rincian|detail|riwayat|data)\b.*\b(tagihan|iuran|pembayaran)\b~u', $text)) {
            return $this->reply('Untuk menjaga kerahasiaan, silakan periksa informasi tagihan dan pembayaran milik Anda melalui Tagihan Saya. Laporan yang telah diterbitkan Admin tersedia melalui Laporan Keuangan. Chatbot tidak menampilkan saldo, nomor rekening, nominal tagihan, atau rincian transaksi.', 'Buka Tagihan Saya', 'resident.invoices.index');
        }

        if (preg_match('~\b(laporan|keuangan|kas)\b~u', $text)) {
            return $this->reply('Silakan buka menu Laporan Keuangan untuk melihat laporan yang sudah diterbitkan Admin. Apabila laporan untuk periode yang Anda perlukan belum tersedia, silakan hubungi pengurus mengenai penerbitannya.', 'Buka Laporan Keuangan', 'resident.reports');
        }

        if (preg_match('~\b(status|ditolak|menunggu|lunas|verifikasi)\b.*\b(bayar|pembayaran|bukti|transfer)\b|\b(bayar|pembayaran|bukti|transfer)\b.*\b(status|ditolak|menunggu|lunas|verifikasi)\b~u', $text)) {
            return $this->reply('Silakan buka Tagihan Saya, pilih tagihan, kemudian periksa status pembayarannya. Bukti yang dikirim akan diperiksa oleh Bendahara. Tagihan dinyatakan lunas setelah pembayaran diterima. Apabila ditolak, silakan baca alasannya dan kirim bukti pengganti melalui halaman status.', 'Buka Tagihan Saya', 'resident.invoices.index');
        }

        if (preg_match('~\b(bayar|membayar|pembayaran|transfer)\b~u', $text)) {
            return $this->reply('Silakan buka Tagihan Saya, pilih tagihan, kemudian pilih Bayar. Ikuti informasi rekening dan nominal yang tercantum pada halaman tersebut. Setelah melakukan transfer, silakan unggah bukti JPG, PNG, atau PDF maksimal 5 MB dan tunggu verifikasi Bendahara.', 'Buka Tagihan Saya', 'resident.invoices.index');
        }

        return $this->reply('Silakan buka Tagihan Saya untuk melihat tagihan milik akun Anda. Gunakan filter tahun, bulan, atau status sesuai kebutuhan. Apabila terdapat ketidaksesuaian, silakan hubungi Bendahara.', 'Buka Tagihan Saya', 'resident.invoices.index');
    }

    private function outOfScope(): array
    {
        return $this->reply('Mohon maaf, saya belum memahami maksud pertanyaan Anda atau pertanyaan tersebut berada di luar cakupan layanan saya. Asisten SIPURI hanya melayani panduan dan informasi terkait Kompleks Puri Indah Jatinangor.', 'Lihat informasi Puri Indah', 'home');
    }

    private function reply(string $message, ?string $label = null, ?string $route = null, ?string $fragment = null): array
    {
        return ['message' => $message, 'links' => $route === null ? [] : [[
            'label' => $label,
            'url' => route($route).($fragment === null ? '' : '#'.$fragment),
        ]]];
    }
}

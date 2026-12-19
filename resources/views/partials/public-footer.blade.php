
@if(request()->routeIs('home'))

<footer class="public-footer">
    <div class="public-width">

        <div class="row g-4">

            {{-- IDENTITAS SIPURI --}}
            <div class="col-lg-5">

                <x-brand class="login-brand"/>

                <p class="mt-3">
                    Portal informasi warga dan layanan lingkungan
                    Perumahan Puri Indah Jatinangor.
                </p>

            </div>

            {{-- NAVIGASI --}}
            <div class="col-sm-6 col-lg-4">

                <h2>Navigasi Cepat</h2>

                <nav aria-label="Navigasi footer">

                    <a href="{{ route('home') }}">Beranda</a>

                    <a href="{{ route('home') }}#profil">
                        Profil Kawasan
                    </a>

                    <a href="{{ route('home') }}#fasilitas">
                        Fasilitas Lingkungan
                    </a>

                    <a href="{{ route('home') }}#kuliner">
                        Kuliner Lingkungan
                    </a>

                    <a href="{{ route('home') }}#pengurus">
                        Pengurus Lingkungan
                    </a>

                </nav>

            </div>

            {{-- BANTUAN --}}
            <div class="col-sm-6 col-lg-3">

                <h2>Bantuan Warga</h2>

                <p>
                    Hubungi pengurus RT setempat untuk bantuan
                    pendaftaran dan informasi lingkungan.
                </p>

            </div>

        </div>

        {{-- COPYRIGHT --}}
        <div class="public-footer-bottom">
            © {{ date('Y') }} SIPURI — Perumahan Puri Indah
            Jatinangor. Hak cipta dilindungi.
        </div>

    </div>
</footer>

@else

<footer class="login-footer">

    <div class="login-footer-inner d-flex align-items-center justify-content-between gap-3">

        <p class="mb-0">
            © {{ date('Y') }} Perumahan Puri Indah Jatinangor.
            Hak cipta dilindungi.
        </p>

        <span class="d-flex align-items-center gap-2">
            <x-login-icon name="lock"/>
            Portal Resmi Warga
        </span>

    </div>

</footer>

@endif

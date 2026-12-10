# Checklist QA — Tumbuhan Lawan Hantu v0.4

Jalankan checklist ini di Godot 4.2+ setelah mengimpor proyek.

- [ ] Proyek terbuka tanpa parse error.
- [ ] Scene utama berjalan.
- [ ] Menu Mulai dan Pilih Level bekerja.
- [ ] Level terkunci tidak dapat dipilih.
- [ ] Kartu tanaman dapat dipilih.
- [ ] Tanaman tidak dapat ditempatkan pada petak terisi.
- [ ] Matahari menghasilkan energi berkala.
- [ ] Proyektil mengenai hantu pada baris yang sama.
- [ ] Kantong memperlambat hantu.
- [ ] Kelapa memberikan damage area.
- [ ] Hantu menyerang tanaman dan mengurangi nyawa saat melewati kebun.
- [ ] Setiap gelombang berhenti spawn setelah jumlah yang ditetapkan.
- [ ] Boss muncul setelah gelombang ketiga selesai.
- [ ] Menang membuka level berikutnya.
- [ ] Kalah tidak membuka level baru.
- [ ] Progres dan skor bertahan setelah aplikasi ditutup.
- [ ] Jeda hanya dapat dilanjutkan melalui tombol LANJUT atau Esc.
- [ ] Input sentuh diuji pada perangkat Android/iOS.

## Tambahan QA v0.5–v0.8
- [ ] PNG sprite sheet dapat diimpor oleh Godot.
- [ ] Tutorial tampil pada sesi pertama dan dapat diselesaikan.
- [ ] Tutorial tidak tampil lagi setelah status tersimpan.
- [ ] Audio manager autoload dimuat tanpa error.
- [ ] Musik dapat dimatikan dan dinyalakan dari pengaturan (integrasi tombol pengaturan masih perlu dilengkapi).
- [ ] Efek suara tanam, hit, spawn, menang dan kalah terdengar.
- [ ] Koin bertambah ketika hantu dikalahkan dan tersimpan.
- [ ] Upgrade damage meningkatkan damage proyektil.
- [ ] Upgrade income meningkatkan energi Matahari.
- [ ] Upgrade durability meningkatkan HP tanaman.
- [ ] Data upgrade bertahan setelah game ditutup.

## v0.9 visual/audio integration
- [ ] Semua 6 sprite tanaman tampil dan frame animasi bergerak.
- [ ] Semua 5 sprite hantu tampil sesuai jenis.
- [ ] Boss Raja Genderuwo memakai sprite boss.
- [ ] Pengaturan musik dapat menyalakan/mematikan musik.
- [ ] Pengaturan efek suara dapat menyalakan/mematikan SFX.
- [ ] Status pengaturan audio tersimpan setelah restart.

## v1.0 release candidate
- [ ] Godot import dan run tanpa error.
- [ ] Lima level dapat diselesaikan dan progres unlock benar.
- [ ] Tidak ada crash/error saat 20+ musuh dan efek aktif.
- [ ] Uji resolusi dan safe-area perangkat.
- [ ] Uji Android release build pada perangkat fisik.
- [ ] Uji iOS build pada perangkat fisik.
- [ ] Uji aplikasi setelah install bersih dan setelah update.
- [ ] Periksa privasi, metadata toko, ikon dan screenshot.

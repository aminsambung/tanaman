# Tumbuhan Lawan Hantu — v1.0 Candidate (gabungan v0.5–v1.0)

Project Godot 4.2+ untuk game tower defense offline bertema Nusantara.

## Pencapaian paket
- v0.5: sprite sheet 6 frame untuk 6 tanaman dan 5 hantu.
- v0.6: AudioManager, musik, efek suara, sistem upgrade.
- v0.7: tutorial awal, koin dan progres upgrade.
- v0.8: integrasi sistem dan dokumentasi QA.
- v0.9: sprite sheet dipakai oleh renderer gameplay; pengaturan musik/SFX tersedia.
- v1.0: metadata project, draft materi toko, panduan publikasi dan checklist release.

## Menjalankan
1. Ekstrak ZIP.
2. Buka `project.godot` dengan Godot 4.2 atau lebih baru.
3. Tunggu import aset.
4. Jalankan project utama.

## Kontrol
- Klik/tap kartu tanaman, lalu klik/tap petak kosong.
- Tombol JEDA untuk menghentikan permainan.
- Esc untuk jeda/lanjut pada keyboard.
- Menu Pengaturan untuk musik dan efek suara.

## Struktur utama
- `scripts/game.gd`: controller dan renderer.
- `scripts/data/game_data.gd`: data unit dan level.
- `scripts/systems/`: save, wave, audio, tutorial, upgrade.
- `assets/sprites/`: sprite sheet tanaman dan hantu.
- `assets/audio/`: musik dan efek suara.
- `docs/releases/`: catatan v0.5–v1.0.
- `tests/QA_CHECKLIST.md`: checklist uji manual.

## Status release
Ini adalah **kandidat source v1.0**, bukan APK/AAB/IPA final. Godot belum dijalankan di lingkungan pembuat paket ini. Import, parse, runtime, balancing, resolusi, performa, Android/iOS device testing, signing dan export masih wajib dilakukan. Jangan publikasikan sebelum semua checklist release lulus.

### Kebutuhan build platform
- Android: Godot export templates, Android SDK, JDK, package ID, signing keystore.
- iOS: macOS, Xcode, Apple Developer signing/provisioning, bundle ID.

## Export presets
File `export_presets.cfg` sudah disediakan dengan preset Android dan iOS dasar.

- Android: preset menghasilkan target `build/android/TumbuhanLawanHantu.apk`.
- iOS: preset menyiapkan target `build/ios/TumbuhanLawanHantu.ipa`.

Sebelum export:
1. Buka project dengan Godot 4.2+ dan pasang **Export Templates** yang cocok dengan versi editor.
2. Untuk Android, pasang dan konfigurasi JDK serta Android SDK di Editor Settings. Ganti `package/unique_name` menjadi application ID milik rilis Anda dan siapkan signing keystore.
3. Untuk iOS, export harus dilakukan dari macOS dengan Xcode. Isi Team ID, Bundle Identifier, sertifikat, dan provisioning profile yang valid.
4. Di Godot, buka **Project > Export**, pilih preset, lalu periksa semua opsi yang ditandai belum dikonfigurasi.

Catatan: preset ini adalah konfigurasi awal, bukan kredensial signing. Jangan masukkan password/keystore pribadi ke ZIP atau repositori publik. Godot dapat menambah atau menyesuaikan opsi preset sesuai versi editor dan platform yang terpasang. Export belum diuji dan file APK/IPA belum dihasilkan.

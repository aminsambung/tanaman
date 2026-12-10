# Export presets — Tumbuhan Lawan Hantu

`export_presets.cfg` menyediakan preset dasar Android dan iOS.

## Android
- Nama preset: Android
- Target: `build/android/TumbuhanLawanHantu.apk`
- Application ID contoh: `com.example.tumbuhanlawanhantu`

Ganti application ID dengan ID final. Konfigurasikan JDK, Android SDK, export templates, dan signing keystore di Godot. Untuk rilis, gunakan keystore milik pengembang dan simpan aman di luar repositori.

## iOS
- Nama preset: iOS
- Target: `build/ios/TumbuhanLawanHantu.ipa`
- Bundle Identifier contoh: `com.example.tumbuhanlawanhantu`

Export iOS memerlukan macOS, Xcode, Apple Developer team, sertifikat, dan provisioning profile yang sesuai. Isi Team ID dan konfigurasi signing sebelum export.

## Verifikasi
Buka **Project > Export** pada Godot 4.2 atau lebih baru. Periksa opsi yang ditandai belum dikonfigurasi. Format dan opsi yang tersedia dapat berbeda menurut versi Godot serta platform yang dipasang.

Preset ini belum membuktikan bahwa project berhasil di-export. APK/AAB/IPA belum dibangun atau diuji.

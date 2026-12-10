# Arsitektur & Desain — v0.4

## Arah produk
Tower defense kasual offline berlatar taman Nusantara pada malam hari. Seluruh ilustrasi prototype masih digambar procedural.

## Loop permainan
1. Pilih satu dari lima wilayah.
2. Kumpulkan energi dari Matahari.
3. Tempatkan tanaman pada grid 9×5.
4. Selesaikan tiga gelombang dengan jumlah spawn terkontrol.
5. Hadapi Raja Genderuwo setelah gelombang ketiga.
6. Buka level berikutnya dan simpan skor terbaik.

## Modul saat ini
| Modul | Tanggung jawab |
|---|---|
| `game.gd` | Controller, input, simulasi dan rendering prototype |
| `GameData` | Data tanaman, hantu, dan nama level |
| `SaveManager` | Penyimpanan lokal JSON |
| `WaveManager` | Jumlah spawn dan indeks gelombang |

## Prioritas pengembangan selanjutnya
1. Pecah controller ke PlantManager, GhostManager, CombatManager, LevelManager dan UI.
2. Tambahkan scene reusable untuk tanaman, hantu, proyektil dan efek.
3. Buat sprite sheet orisinal serta animasi idle/attack/hit/death.
4. Tambahkan audio, tutorial, upgrade, objective level dan variasi map.
5. Uji otomatis dan uji manual di Godot, Android, serta iOS.
6. Siapkan preset export dan materi publikasi.

## Batas verifikasi
Kode dan struktur telah diperbarui dalam paket v0.4. Editor Godot tidak tersedia pada lingkungan pembuatan ini, sehingga parse, runtime, performa perangkat dan export belum dinyatakan lulus.

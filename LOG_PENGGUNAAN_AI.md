# Log Penggunaan AI

| Tanggal | Kegiatan | Bantuan AI | Pemeriksaan atau keputusan pengguna |
|---|---|---|---|
| 14 Desember 2026 | Rencana desain | Menyusun palet, tipografi, jarak, dan wireframe katalog, detail, formulir, serta koleksi. | Pengguna menyetujui rencana sebelum implementasi layar. |
| 14 Desember 2026 | Struktur proyek dan dependensi | Menyiapkan kerangka Flutter, struktur folder, aset font lokal, serta paket HTTP dan Firebase. | `flutter pub get` berhasil. |
| 14 Desember 2026 | Model, service, dan state | Menyusun model JSON manual, kontrak service, fallback lokal, integrasi Open Library, POST simulasi, Firestore, dan central store. | Kode diperiksa dengan analyzer dan dites menggunakan implementasi service palsu. |
| 14 Desember 2026 | Layar dan tema | Membuat katalog, detail buku, formulir peminjaman, koleksi, navigasi, mode terang/gelap, dan sampul cadangan. | Widget test memeriksa katalog; tes validasi dan model dijalankan. |
| 14 Desember 2026 | Firebase dan dokumentasi | Menyiapkan placeholder konfigurasi, autentikasi anonim, aturan Firestore, README, perbandingan state, serta naskah video. | Firebase nyata memerlukan proyek dan konfigurasi milik pengguna; fallback lokal tetap dapat dipakai. |
| 14 Desember 2026 | Pemeriksaan akhir | Menjalankan `flutter test`, `flutter analyze`, dan `flutter build web`. | Seluruh tes lulus, analyzer bersih, dan web berhasil dibangun. |
| 15 Desember 2026 | Persiapan Firebase Web | Memasang Firebase CLI dan FlutterFire CLI, menambahkan konfigurasi deployment rules, dan menyiapkan panduan pengaitan akun. | CLI terverifikasi; login Google dan pemilihan proyek perlu dilakukan pemilik akun. |

AI membantu menyusun dan meninjau draf kode serta dokumen. Pemilik tugas tetap perlu memahami alur aplikasi dan menyesuaikan konfigurasi Firebase pada proyeknya sendiri.

# Naskah Video Demo

Durasi sasaran: 4 sampai 5 menit.

## 1. Pembuka — 20 detik

“Saya M Rifan Afandi, NIM 240121047. Saya mengerjakan Tugas Pemantapan 3 mata kuliah Pemrograman Berbasis Platform IF520. Aplikasi saya bernama Ruang Baca, prototipe perpustakaan kampus yang memakai central store `InheritedWidget`.”

## 2. Katalog — 50 detik

Tampilkan katalog. Cari buku berdasarkan judul atau penulis, lalu pilih kategori. Jelaskan bahwa buku ditampilkan menggunakan `ListView.builder`. Tunjukkan penanda data lokal dan tombol “Coba lagi” saat katalog online tidak tersedia.

## 3. Detail buku dan favorit — 40 detik

Buka satu buku dan tunjukkan sampul, penulis, penerbit, tahun terbit, ringkasan, serta status ketersediaan. Ketuk sampul dua kali untuk mengubah favorit. Tunjukkan animasi Hero dari kartu katalog ke detail.

## 4. Formulir peminjaman — 60 detik

Ketuk “Pinjam buku”. Kirim formulir kosong agar validasi nama, NIM, dan durasi terlihat. Isi data demo lalu ajukan pinjaman. Jelaskan `GlobalKey<FormState>`, validator, `onSaved`, serta dialog konfirmasi dan tanggal jatuh tempo.

## 5. Pinjaman dan favorit — 55 detik

Buka tab Pinjaman dan Favorit. Geser pinjaman untuk mengembalikan buku, lalu gunakan tindakan “Urungkan” pada SnackBar. Ulangi tindakan geser pada favorit untuk menghapus dan memulihkannya.

## 6. Layanan dan state — 55 detik

Jelaskan alur Open Library, fallback katalog lokal, POST simulasi JSONPlaceholder, dan penyimpanan status pinjaman di Firestore. Tunjukkan bagaimana `LibraryStore.of(context)` mendapatkan state dan nomor versi dipakai oleh `updateShouldNotify` untuk mendeteksi perubahan.

## 7. Penutup — 20 detik

Tunjukkan mode gelap dan terang. Ringkas alasan memilih central store untuk prototipe kecil, lalu tunjukkan bahwa aplikasi dapat dijalankan lewat Chrome dengan `flutter run -d chrome`.

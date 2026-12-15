# Ruang Baca

Proyek individu untuk **Tugas Pemantapan 3** mata kuliah **Pemrograman Berbasis Platform (IF520)**. Ruang Baca adalah prototipe aplikasi perpustakaan kampus berbasis Flutter yang menyediakan katalog buku, detail koleksi, formulir peminjaman, daftar pinjaman dan favorit, serta central store dengan `InheritedWidget`.

## Identitas mahasiswa

- **Nama:** M RIFAN AFANDI
- **NIM:** 240121047
- **Kelas:** 5-TIF-B2-02

## Menjalankan aplikasi

Target web sudah disiapkan. Di komputer Windows yang memiliki Chrome:

```powershell
flutter pub get
flutter run -d chrome
```

Untuk membuka versi web dari iPhone yang berada pada jaringan Wi-Fi yang sama dengan komputer:

```powershell
flutter run -d web-server --web-hostname=0.0.0.0 --web-port=8080
ipconfig
```

Buka `http://ALAMAT-IP-KOMPUTER:8080` di Safari. Jika Windows Firewall meminta izin, izinkan koneksi pada jaringan privat. Ini menjalankan aplikasi web, bukan aplikasi iOS native.

Untuk menjalankan Android native, pasang Android Studio, Android SDK, dan sebuah Android Virtual Device. Untuk menjalankan iOS native pada simulator atau iPhone, dibutuhkan Mac dengan Xcode. Windows tidak dapat menjalankan simulator iOS.

## Fitur

- Katalog dari Open Library dengan pencarian, kategori, sampul, serta data lokal cadangan.
- Detail buku dengan status ketersediaan, animasi sampul, dan favorit melalui ketuk dua kali.
- Form peminjaman dengan `Form`, `GlobalKey<FormState>`, validator, `onSaved`, dan dialog konfirmasi.
- Tab pinjaman dan favorit. Geser pinjaman untuk mengembalikan atau favorit untuk menghapus; SnackBar menyediakan tindakan urungkan.
- Central store berbasis `InheritedWidget` dan `StatefulWidget`; daftar buku, favorit, dan pinjaman berada dalam satu sumber state.
- Mode terang dan gelap, Plus Jakarta Sans lokal, serta sampul pengganti saat gambar gagal dimuat.
- JSONPlaceholder untuk simulasi POST, tanpa mengirim nama atau NIM ke layanan tersebut.
- Firestore untuk membaca dan mengubah status pinjaman setelah konfigurasi Firebase.

## Struktur utama

```text
lib/
  models/       Model buku, pinjaman, dan validasi
  services/     Open Library, JSONPlaceholder, Firestore, dan fallback
  state/        Central store aplikasi
  theme/        Warna, jarak, teks, dan tema
  screens/      Katalog, detail, formulir, koleksi, dan shell navigasi
  widgets/      Sampul, kartu buku, keadaan kosong, dan status
assets/fonts/   Plus Jakarta Sans dan lisensi SIL Open Font License
test/           Unit test dan widget test
firestore.rules Aturan akses pinjaman berdasarkan UID Firebase Auth
```

## Mengaktifkan Firebase

Firebase bersifat opsional untuk demo awal. Tanpa konfigurasi, katalog memakai fallback lokal dan pinjaman disimpan di memori selama sesi aplikasi.

Favorit dan pinjaman pada mode lokal hanya hidup selama sesi aplikasi. Favorit belum disinkronkan ke Firestore.

1. Buat proyek di [Firebase Console](https://console.firebase.google.com/), lalu aktifkan Cloud Firestore.
2. Di Authentication, buka Sign-in method dan aktifkan Anonymous. Aplikasi memakai akun anonim untuk mengikat data Firestore ke UID pengguna.
3. Pasang Node.js 18 atau lebih baru, kemudian pasang Firebase CLI dan FlutterFire CLI:

   ```powershell
   npm install -g firebase-tools
   firebase login
   dart pub global activate flutterfire_cli
   ```

   Setelah aktivasi, tutup lalu buka kembali PowerShell. Jika `flutterfire` belum dikenali, pastikan `%LOCALAPPDATA%\Pub\Cache\bin` ada di PATH.

4. Dari folder proyek, jalankan `flutterfire configure`. Pilih proyek Firebase dan platform Web. Perintah ini mengganti `lib/firebase_options.dart` sementara dengan konfigurasi platform proyekmu.
5. Cari ID proyek dengan `firebase projects:list`, lalu terbitkan aturan yang sudah disiapkan:

   ```powershell
   firebase deploy --only firestore:rules --project ID_PROYEK_FIREBASE
   ```

   Ganti `ID_PROYEK_FIREBASE` dengan ID proyek yang tampil di daftar. Aturan di `firestore.rules` hanya mengizinkan pengguna membaca dan mengubah pinjaman milik UID-nya.
6. Jalankan kembali aplikasi:

   ```powershell
   flutter pub get
   flutter run -d chrome
   ```

Dokumentasi resmi: [setup Firebase untuk Flutter](https://firebase.google.com/docs/flutter/setup), [Firebase CLI](https://firebase.google.com/docs/cli), dan [autentikasi anonim](https://firebase.google.com/docs/auth/flutter/anonymous-auth).

Akun anonim cocok untuk prototipe. Datanya tidak dapat dipulihkan jika sesi anonim hilang atau data aplikasi dibersihkan. NIM tetap merupakan data pribadi; gunakan aturan Firestore yang terbit di `firestore.rules` dan jangan menggantinya dengan akses publik.

## Pemeriksaan

```powershell
flutter test
flutter analyze
flutter build web
```

## Dokumen tugas

- [Perbandingan pendekatan state](DOKUMENTASI_PERBANDINGAN_STATE.md)
- [Log penggunaan AI](LOG_PENGGUNAAN_AI.md)
- [Naskah video](NASKAH_VIDEO.md)

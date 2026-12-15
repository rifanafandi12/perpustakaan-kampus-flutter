abstract final class AppStrings {
  static const appName = 'Ruang Baca';
  static const institutionLabel = 'PERPUSTAKAAN KAMPUS';
  static const catalog = 'Katalog';
  static const loans = 'Pinjaman';
  static const favorites = 'Favorit';
  static const collection = 'Koleksi saya';
  static const searchHint = 'Cari judul, penulis, atau topik';
  static const clearSearch = 'Hapus pencarian';
  static const saveFavorite = 'Simpan favorit';
  static const saveToFavorites = 'Simpan ke favorit';
  static const bookInformation = 'Informasi buku';
  static const publisher = 'Penerbit';
  static const publicationYear = 'Tahun terbit';
  static const unknown = 'Tidak diketahui';
  static const borrowerData = 'Data peminjam';
  static const submittingLoan = 'Menyimpan pinjaman';
  static const finish = 'Selesai';
  static const cancel = 'Batal';
  static const borrowed = 'Sedang dipinjam';
  static const returnConfirmation = 'Tandai buku ini sudah dikembalikan?';
  static const cloudConnected = 'Tersinkron dengan Firebase';
  static const localSession = 'Tersimpan pada sesi perangkat ini';
  static const localData = 'Data lokal';
  static const onlineData = 'Katalog Open Library';
  static const retry = 'Coba lagi';
  static const loading = 'Memuat katalog buku';
  static const unknownTitle = 'Judul tidak tersedia';
  static const unknownAuthor = 'Penulis tidak diketahui';
  static const generalCategory = 'Koleksi umum';
  static const missingDescription = 'Deskripsi buku belum tersedia.';
  static const noResultsTitle = 'Buku tidak ditemukan';
  static const noResultsBody = 'Coba kata kunci atau kategori yang berbeda.';
  static const noLoansTitle = 'Belum ada pinjaman';
  static const noLoansBody = 'Buku yang kamu pinjam akan muncul di sini.';
  static const noFavoritesTitle = 'Belum ada favorit';
  static const noFavoritesBody =
      'Simpan buku pilihanmu untuk menemukannya lagi.';
  static const detail = 'Detail buku';
  static const borrow = 'Pinjam buku';
  static const unavailable = 'Sedang tidak tersedia';
  static const available = 'Tersedia';
  static const borrowForm = 'Formulir peminjaman';
  static const fullName = 'Nama lengkap';
  static const studentId = 'NIM';
  static const duration = 'Lama pinjam';
  static const submitBorrow = 'Ajukan pinjaman';
  static const confirmationTitle = 'Pinjaman tercatat';
  static const returnBook = 'Kembalikan buku';
  static const removeFavorite = 'Hapus dari favorit';
  static const undo = 'Urungkan';
  static const returned = 'Buku dikembalikan';
  static const favoriteRemoved = 'Buku dihapus dari favorit';
  static const chooseDuration = 'Pilih lama peminjaman';
  static const sevenDays = '7 hari';
  static const fourteenDays = '14 hari';
  static const twentyOneDays = '21 hari';
  static const retryCatalogMessage =
      'Koneksi katalog belum tersedia. Data lokal ditampilkan.';
  static const localLoanMessage =
      'Pinjaman tersimpan pada sesi ini. Hubungkan Firebase untuk sinkronisasi.';
  static const cloudLoanMessage = 'Pinjaman berhasil disimpan ke koleksi.';
  static const doubleTapFavorite =
      'Ketuk dua kali sampul untuk mengubah favorit.';
  static const themeLight = 'Aktifkan mode terang';
  static const themeDark = 'Aktifkan mode gelap';

  static String dueDate(String date) => 'Jatuh tempo $date';
  static String remainingCopies(int count) => '$count eksemplar tersedia';
  static String favoriteAdded(String title) => '$title ditambahkan ke favorit';
  static String favoriteRemovedTitle(String title) =>
      '$title dihapus dari favorit';
}

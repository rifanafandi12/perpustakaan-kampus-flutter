class LoanFormValidators {
  const LoanFormValidators._();

  static String? validateName(String? value) {
    final name = value?.trim() ?? '';
    if (name.isEmpty) return 'Nama lengkap wajib diisi.';
    if (name.length < 2) return 'Nama minimal terdiri dari 2 karakter.';
    return null;
  }

  static String? validateStudentId(String? value) {
    final id = value?.trim() ?? '';
    if (id.isEmpty) return 'NIM wajib diisi.';
    if (!RegExp(r'^\d{5,15}$').hasMatch(id)) {
      return 'NIM harus berupa 5 sampai 15 angka.';
    }
    return null;
  }

  static String? validateDuration(int? value) {
    if (value == null) return 'Pilih lama peminjaman.';
    if (![7, 14, 21].contains(value)) return 'Pilih durasi yang tersedia.';
    return null;
  }
}

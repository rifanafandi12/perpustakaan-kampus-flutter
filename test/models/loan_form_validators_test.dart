import 'package:flutter_test/flutter_test.dart';
import 'package:perpustakaan_kampus/models/loan_form_validators.dart';

void main() {
  group('validasi nama peminjam', () {
    test('menolak nama kosong', () {
      expect(LoanFormValidators.validateName('  '), isNotNull);
    });

    test('menerima nama yang layak', () {
      expect(LoanFormValidators.validateName('Rifan Afandi'), isNull);
    });
  });

  group('validasi NIM', () {
    test('menerima NIM berisi 5 sampai 15 angka', () {
      expect(LoanFormValidators.validateStudentId('240121047'), isNull);
    });

    test('menolak NIM yang mengandung huruf', () {
      expect(LoanFormValidators.validateStudentId('24012A047'), isNotNull);
    });
  });

  test('validasi durasi peminjaman membatasi pilihan yang tersedia', () {
    expect(LoanFormValidators.validateDuration(null), isNotNull);
    expect(LoanFormValidators.validateDuration(14), isNull);
    expect(LoanFormValidators.validateDuration(10), isNotNull);
  });
}

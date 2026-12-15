import 'package:flutter_test/flutter_test.dart';
import 'package:perpustakaan_kampus/models/loan.dart';

void main() {
  test('fromJson dan toJson mempertahankan pinjaman dan tanggal', () {
    final loan = Loan.fromJson(<String, dynamic>{
      'id': 'loan-1',
      'book': <String, dynamic>{
        'id': 'book-1',
        'title': 'Buku Contoh',
        'author': 'Penulis Contoh',
        'category': 'Fiksi',
        'description': 'Ringkasan buku.',
      },
      'borrowerName': 'Nama Peminjam',
      'studentId': '240121047',
      'durationDays': 14,
      'borrowedAt': '2026-12-01T10:00:00.000',
      'dueAt': '2026-12-15T10:00:00.000',
      'status': Loan.activeStatus,
    });

    final restored = Loan.fromJson(loan.toJson());

    expect(restored.id, 'loan-1');
    expect(restored.book.title, 'Buku Contoh');
    expect(restored.borrowerName, 'Nama Peminjam');
    expect(restored.studentId, '240121047');
    expect(restored.durationDays, 14);
    expect(restored.dueAt, DateTime(2026, 12, 15, 10));
    expect(restored.isActive, isTrue);
  });
}

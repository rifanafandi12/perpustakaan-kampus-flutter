import 'package:flutter_test/flutter_test.dart';
import 'package:perpustakaan_kampus/models/book.dart';

void main() {
  test('fromJson dan toJson mempertahankan data buku', () {
    final book = Book.fromJson(<String, dynamic>{
      'key': '/works/OL123W',
      'title': 'Buku Contoh',
      'author_name': <String>['Penulis Contoh'],
      'subject': <String>['Sains'],
      'first_publish_year': 2022,
      'cover_i': 12345,
    });

    final restored = Book.fromJson(book.toJson());

    expect(restored.id, '/works/OL123W');
    expect(restored.title, 'Buku Contoh');
    expect(restored.author, 'Penulis Contoh');
    expect(restored.category, 'Sains');
    expect(restored.publishYear, 2022);
    expect(
      restored.coverUrl,
      'https://covers.openlibrary.org/b/id/12345-M.jpg',
    );
  });

  test('teks dari API dibersihkan dari emoji', () {
    final symbol = String.fromCharCode(0x1F4DA);
    final book = Book.fromJson(<String, dynamic>{
      'title': 'Buku dengan simbol $symbol',
      'author_name': <String>['Penulis'],
      'subject': <String>['Sains'],
    });

    expect(book.title, 'Buku dengan simbol');
  });
}

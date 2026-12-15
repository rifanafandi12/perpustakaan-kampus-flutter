import 'book.dart';

class CatalogResult {
  const CatalogResult({
    required this.books,
    required this.isLocal,
    this.message,
  });

  final List<Book> books;
  final bool isLocal;
  final String? message;
}

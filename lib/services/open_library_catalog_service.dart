import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/book.dart';
import '../models/catalog_result.dart';
import '../utils/text_sanitizer.dart';
import 'catalog_service.dart';
import 'local_library_data.dart';

class OpenLibraryCatalogService implements CatalogService {
  OpenLibraryCatalogService({required http.Client client}) : _client = client;

  final http.Client _client;

  @override
  Future<CatalogResult> fetchBooks(String query) async {
    final cleanedQuery = sanitizePlainText(query);
    final uri = Uri.https('openlibrary.org', '/search.json', <String, String>{
      'q': cleanedQuery.isEmpty ? 'subject:fiction' : cleanedQuery,
      'limit': '30',
      'fields':
          'key,title,author_name,cover_i,publisher,first_publish_year,subject',
    });

    try {
      final response = await _client
          .get(uri)
          .timeout(const Duration(seconds: 12));
      if (response.statusCode != 200) {
        throw const FormatException('Katalog tidak dapat dimuat.');
      }
      final decoded = jsonDecode(utf8.decode(response.bodyBytes));
      if (decoded is! Map<String, dynamic> || decoded['docs'] is! List) {
        throw const FormatException('Data katalog tidak sesuai format.');
      }

      final books = (decoded['docs'] as List)
          .whereType<Map>()
          .map((entry) => Book.fromJson(Map<String, dynamic>.from(entry)))
          .where((book) => book.title.isNotEmpty && book.author.isNotEmpty)
          .toList(growable: false);
      return CatalogResult(books: books, isLocal: false);
    } on Object {
      return CatalogResult(
        books: LocalLibraryData.books,
        isLocal: true,
        message: 'Koneksi katalog belum tersedia. Data lokal ditampilkan.',
      );
    }
  }
}

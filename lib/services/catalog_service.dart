import '../models/catalog_result.dart';

abstract interface class CatalogService {
  Future<CatalogResult> fetchBooks(String query);
}

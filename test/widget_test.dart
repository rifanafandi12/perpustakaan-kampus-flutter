import 'package:flutter_test/flutter_test.dart';
import 'package:perpustakaan_kampus/models/book.dart';
import 'package:perpustakaan_kampus/models/catalog_result.dart';
import 'package:perpustakaan_kampus/models/loan.dart';
import 'package:perpustakaan_kampus/screens/library_app.dart';
import 'package:perpustakaan_kampus/services/app_dependencies.dart';
import 'package:perpustakaan_kampus/services/catalog_service.dart';
import 'package:perpustakaan_kampus/services/loan_request_service.dart';
import 'package:perpustakaan_kampus/services/loan_store_service.dart';
import 'package:perpustakaan_kampus/theme/app_strings.dart';

void main() {
  testWidgets('katalog menampilkan buku dari service yang disuntikkan', (
    tester,
  ) async {
    final dependencies = AppDependencies(
      catalogService: _FakeCatalogService(),
      loanRequestService: _FakeLoanRequestService(),
      loanStoreService: _FakeLoanStoreService(),
    );

    await tester.pumpWidget(LibraryApp(dependencies: dependencies));
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.appName), findsOneWidget);
    expect(find.text('Buku Uji'), findsNWidgets(2));
    expect(find.text('Katalog'), findsOneWidget);
  });
}

class _FakeCatalogService implements CatalogService {
  @override
  Future<CatalogResult> fetchBooks(String query) async => CatalogResult(
    books: const <Book>[
      Book(
        id: 'book-test',
        title: 'Buku Uji',
        author: 'Penulis Uji',
        category: 'Sains',
        description: 'Deskripsi untuk pengujian tampilan.',
      ),
    ],
    isLocal: true,
  );
}

class _FakeLoanRequestService implements LoanRequestService {
  @override
  Future<void> submit(Loan loan) async {}
}

class _FakeLoanStoreService implements LoanStoreService {
  @override
  bool get isCloudBacked => false;

  @override
  Future<List<Loan>> fetchLoans() async => const <Loan>[];

  @override
  Future<void> saveLoan(Loan loan) async {}

  @override
  Future<void> updateStatus(String id, String status) async {}
}

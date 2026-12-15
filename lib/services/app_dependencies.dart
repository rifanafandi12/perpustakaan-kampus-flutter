import 'package:http/http.dart' as http;

import 'firebase_bootstrap.dart';
import 'in_memory_loan_store.dart';
import 'json_placeholder_loan_request_service.dart';
import 'loan_request_service.dart';
import 'loan_store_service.dart';
import 'open_library_catalog_service.dart';
import 'catalog_service.dart';

class AppDependencies {
  const AppDependencies({
    required this.catalogService,
    required this.loanRequestService,
    required this.loanStoreService,
  });

  final CatalogService catalogService;
  final LoanRequestService loanRequestService;
  final LoanStoreService loanStoreService;

  static Future<AppDependencies> create({http.Client? client}) async {
    final loanStore = await FirebaseBootstrap.tryInitialize();
    final sharedClient = client ?? http.Client();
    return AppDependencies(
      catalogService: OpenLibraryCatalogService(client: sharedClient),
      loanRequestService: JsonPlaceholderLoanRequestService(
        client: sharedClient,
      ),
      loanStoreService: loanStore ?? InMemoryLoanStore(),
    );
  }
}

import '../models/loan.dart';
import 'loan_store_service.dart';

class InMemoryLoanStore implements LoanStoreService {
  final Map<String, Loan> _loans = <String, Loan>{};

  @override
  bool get isCloudBacked => false;

  @override
  Future<List<Loan>> fetchLoans() async =>
      _loans.values.toList(growable: false);

  @override
  Future<void> saveLoan(Loan loan) async {
    _loans[loan.id] = loan;
  }

  @override
  Future<void> updateStatus(String id, String status) async {
    final loan = _loans[id];
    if (loan != null) _loans[id] = loan.withStatus(status);
  }
}

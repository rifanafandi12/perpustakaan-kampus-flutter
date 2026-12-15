import '../models/loan.dart';

abstract interface class LoanStoreService {
  bool get isCloudBacked;

  Future<List<Loan>> fetchLoans();

  Future<void> saveLoan(Loan loan);

  Future<void> updateStatus(String id, String status);
}

import '../models/loan.dart';

abstract interface class LoanRequestService {
  Future<void> submit(Loan loan);
}

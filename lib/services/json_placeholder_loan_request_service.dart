import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/loan.dart';
import '../utils/text_sanitizer.dart';
import 'loan_request_service.dart';

class JsonPlaceholderLoanRequestService implements LoanRequestService {
  JsonPlaceholderLoanRequestService({required http.Client client})
    : _client = client;

  final http.Client _client;

  @override
  Future<void> submit(Loan loan) async {
    final response = await _client
        .post(
          Uri.https('jsonplaceholder.typicode.com', '/posts'),
          headers: const <String, String>{'Content-Type': 'application/json'},
          body: jsonEncode(<String, Object>{
            'title': 'Permintaan pinjaman buku',
            'bookId': sanitizePlainText(loan.book.id),
            'durationDays': loan.durationDays,
          }),
        )
        .timeout(const Duration(seconds: 12));

    if (response.statusCode != 201) {
      throw const FormatException('Simulasi pengajuan pinjaman gagal.');
    }
  }
}

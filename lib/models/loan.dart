import 'book.dart';
import '../utils/text_sanitizer.dart';

class Loan {
  const Loan({
    required this.id,
    required this.book,
    required this.borrowerName,
    required this.studentId,
    required this.durationDays,
    required this.borrowedAt,
    required this.dueAt,
    this.status = activeStatus,
  });

  static const activeStatus = 'aktif';
  static const returnedStatus = 'dikembalikan';

  final String id;
  final Book book;
  final String borrowerName;
  final String studentId;
  final int durationDays;
  final DateTime borrowedAt;
  final DateTime dueAt;
  final String status;

  bool get isActive => status == activeStatus;

  Loan withStatus(String value) => Loan(
    id: id,
    book: book,
    borrowerName: borrowerName,
    studentId: studentId,
    durationDays: durationDays,
    borrowedAt: borrowedAt,
    dueAt: dueAt,
    status: value,
  );

  factory Loan.fromJson(Map<String, dynamic> json) {
    final rawBook = json['book'];
    final rawBorrowedAt = DateTime.tryParse(
      json['borrowedAt']?.toString() ?? '',
    );
    final rawDueAt = DateTime.tryParse(json['dueAt']?.toString() ?? '');
    return Loan(
      id: sanitizePlainText(json['id']?.toString() ?? ''),
      book: Book.fromJson(
        rawBook is Map<String, dynamic>
            ? rawBook
            : rawBook is Map
            ? Map<String, dynamic>.from(rawBook)
            : const <String, dynamic>{},
      ),
      borrowerName: sanitizePlainText(json['borrowerName']?.toString() ?? ''),
      studentId: sanitizePlainText(json['studentId']?.toString() ?? ''),
      durationDays: int.tryParse(json['durationDays']?.toString() ?? '') ?? 0,
      borrowedAt: rawBorrowedAt ?? DateTime.fromMillisecondsSinceEpoch(0),
      dueAt: rawDueAt ?? DateTime.fromMillisecondsSinceEpoch(0),
      status: sanitizePlainText(json['status']?.toString() ?? activeStatus),
    );
  }

  Map<String, dynamic> toJson() => <String, dynamic>{
    'id': id,
    'book': book.toJson(),
    'borrowerName': borrowerName,
    'studentId': studentId,
    'durationDays': durationDays,
    'borrowedAt': borrowedAt.toIso8601String(),
    'dueAt': dueAt.toIso8601String(),
    'status': status,
  };
}

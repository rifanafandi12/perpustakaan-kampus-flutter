import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/loan.dart';
import 'loan_store_service.dart';

class FirestoreLoanStore implements LoanStoreService {
  FirestoreLoanStore(this._firestore, {required String ownerId})
    : _ownerId = ownerId;

  final FirebaseFirestore _firestore;
  final String _ownerId;

  CollectionReference<Map<String, dynamic>> get _collection =>
      _firestore.collection('loans');

  @override
  bool get isCloudBacked => true;

  @override
  Future<List<Loan>> fetchLoans() async {
    final snapshot = await _collection
        .where('ownerId', isEqualTo: _ownerId)
        .get();
    return snapshot.docs
        .map(
          (document) => Loan.fromJson(<String, dynamic>{
            ...document.data(),
            'id': document.id,
          }),
        )
        .toList(growable: false);
  }

  @override
  Future<void> saveLoan(Loan loan) async {
    await _collection.doc(loan.id).set(<String, dynamic>{
      ...loan.toJson(),
      'ownerId': _ownerId,
    });
  }

  @override
  Future<void> updateStatus(String id, String status) async {
    await _collection.doc(id).update(<String, Object>{'status': status});
  }
}

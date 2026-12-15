import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';

import '../firebase_options.dart';
import 'firestore_loan_store.dart';
import 'loan_store_service.dart';

abstract final class FirebaseBootstrap {
  static Future<LoanStoreService?> tryInitialize() async {
    final options = DefaultFirebaseOptions.currentPlatform;
    if (options == null) return null;
    try {
      if (Firebase.apps.isEmpty) {
        await Firebase.initializeApp(options: options);
      }
      final auth = FirebaseAuth.instance;
      final user = auth.currentUser ?? (await auth.signInAnonymously()).user;
      if (user == null) return null;
      return FirestoreLoanStore(FirebaseFirestore.instance, ownerId: user.uid);
    } on Object {
      return null;
    }
  }
}

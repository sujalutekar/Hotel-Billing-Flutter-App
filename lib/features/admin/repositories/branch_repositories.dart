import 'package:cloud_firestore/cloud_firestore.dart';

class BranchRepositories {
  final FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;

  Future<void> addNewBranch({
    required String branchName,
    required String address,
    required String hotelId,
  }) async {
    try {
      await _firebaseFirestore.collection('hotels').doc(hotelId).set({
        'hotelId': hotelId,
        'branchName': branchName,
        'address': address,
        'createdAt': FieldValue.serverTimestamp(),
      });

      _firebaseFirestore
          .collection('hotels')
          .doc(hotelId)
          .collection('menu')
          .doc(hotelId)
          .set({'createdAt': FieldValue.serverTimestamp()});
    } catch (e) {
      throw Exception('Failed to add new branch: $e');
    }
  }
}

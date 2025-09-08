import 'package:cloud_firestore/cloud_firestore.dart';

class CartRepositories {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<String?> submitOrder({
    required String hotelId,
    required List<Map<String, dynamic>> items,
    required double total,
  }) async {
    try {
      final ref = await _firestore
          .collection('hotels')
          .doc(hotelId)
          .collection('orders')
          .add({
            'hotelId': hotelId,
            'createdAt': FieldValue.serverTimestamp(),
            'items': items,
            'total': total,
          });
      return ref.id;
    } catch (_) {
      return null;
    }
  }
}

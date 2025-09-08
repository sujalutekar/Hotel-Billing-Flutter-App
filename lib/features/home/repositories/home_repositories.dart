import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';

class HomeRepositories {
  final FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;

  Future<DocumentSnapshot<Map<String, dynamic>>?> getCurrentHotelData({
    required String hotelId,
  }) async {
    try {
      final doc = await _firebaseFirestore
          .collection('hotels')
          .doc(hotelId)
          .get();
      return doc;
    } catch (e) {
      log('Failed to fetch hotel data: $e');
      return null;
    }
  }
}

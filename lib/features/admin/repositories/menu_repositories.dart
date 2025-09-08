import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';

class MenuRepositories {
  final FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;

  Future<void> addNewCategory({
    required String categoryName,
    required String hotelId,
  }) async {
    try {
      await _firebaseFirestore
          .collection('hotels')
          .doc(hotelId)
          .collection('menu')
          .doc(categoryName)
          .set({'categoryName': categoryName});
    } catch (e) {
      log('Failed to add new category: $e');
    }
  }

  Future<void> addDishToCategory({
    required String hotelId,
    required String categoryId,
    required String dishName,
    required double dishPrice,
  }) async {
    try {
      await _firebaseFirestore
          .collection('hotels')
          .doc(hotelId)
          .collection('menu')
          .doc(categoryId)
          .collection('dishes')
          .add({
            'dishName': dishName,
            'dishPrice': dishPrice,
            'createdAt': FieldValue.serverTimestamp(),
          });
    } catch (e) {
      log('Failed to add dish to category: $e');
      throw e;
    }
  }

  Future<void> editSingleDish({
    required String hotelId,
    required String categoryId,
    required String dishName,
    required double dishPrice,
  }) async {
    try {
      await _firebaseFirestore
          .collection('hotels')
          .doc(hotelId)
          .collection('menu')
          .doc(categoryId)
          .collection('dishes')
          .where('dishName', isEqualTo: dishName)
          .get()
          .then((querySnapshot) async {
            if (querySnapshot.docs.isNotEmpty) {
              final docId = querySnapshot.docs.first.id;
              await _firebaseFirestore
                  .collection('hotels')
                  .doc(hotelId)
                  .collection('menu')
                  .doc(categoryId)
                  .collection('dishes')
                  .doc(docId)
                  .update({'dishName': dishName, 'dishPrice': dishPrice});
            } else {
              log('Dish not found for editing');
            }
          });
    } catch (e) {
      log(e.toString());
    }
  }
}

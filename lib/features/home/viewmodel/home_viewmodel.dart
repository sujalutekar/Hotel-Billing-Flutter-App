import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:hotel_billing/features/home/repositories/home_repositories.dart';

class HomeViewmodel with ChangeNotifier {
  final HomeRepositories _homeRepositories = HomeRepositories();

  DocumentSnapshot<Map<String, dynamic>>? _currentHotelData;

  DocumentSnapshot<Map<String, dynamic>>? get currentHotelData =>
      _currentHotelData;

  Future<void> getCurrentHotelData({required String hotelId}) async {
    try {
      final doc = await _homeRepositories.getCurrentHotelData(hotelId: hotelId);

      if (doc != null && doc.exists) {
        _currentHotelData = doc;
        final data = doc.data();
        log(
          data?['branchName']?.toString() ?? 'Unknown',
          name: 'Home viewmodel : current hotel name',
        );
      } else {
        _currentHotelData = null;
        log('Hotel doc not found or null');
      }

      notifyListeners();
    } catch (e) {
      log(e.toString());
    }
  }
}

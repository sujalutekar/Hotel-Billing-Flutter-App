import 'package:flutter/material.dart';
import 'package:hotel_billing/features/auth/model/user_model.dart';

class CurrentUsermodel with ChangeNotifier {
  UserModel _userModel = UserModel(
    id: '',
    name: '',
    email: '',
    isAdmin: false,
    hotelId: '',
  );

  UserModel get userModel => _userModel;

  void setUserModel(UserModel newUserModel) {
    _userModel = newUserModel;
    notifyListeners();
  }

  void retestUserModel() {
    _userModel = UserModel(
      id: '',
      name: '',
      email: '',
      isAdmin: false,
      hotelId: '',
    );
  }
}

// ignore_for_file: use_build_context_synchronously

import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:hotel_billing/core/provider/current_usermodel.dart';
import 'package:hotel_billing/core/utils.dart';
import 'package:hotel_billing/features/admin/view/pages/admin_dashboard_page.dart';
import 'package:hotel_billing/features/auth/repositories/auth_repositories.dart';
import 'package:hotel_billing/features/home/view/pages/home_page.dart';
import 'package:provider/provider.dart';

class AuthViewmodel with ChangeNotifier {
  final AuthRepositories _authRepositories = AuthRepositories();

  bool _isLoading = false;

  bool get isLoading => _isLoading;

  void registerWithEmailAndPassword({
    required BuildContext context,
    required String name,
    required String email,
    required String password,
    required String confirmPassword,
    required String hotelId,
  }) async {
    final currentUsermodel = Provider.of<CurrentUsermodel>(
      context,
      listen: false,
    );

    _isLoading = true;
    notifyListeners();

    try {
      if (password != confirmPassword) {
        showErrorSnackBar(context, "Passwords do not match");
        log('Passwords do not match');

        _isLoading = false;
        notifyListeners();

        return null;
      } else if (name.isEmpty ||
          !email.endsWith('@gmail.com') ||
          password.isEmpty ||
          confirmPassword.isEmpty ||
          hotelId.isEmpty) {
        showErrorSnackBar(context, "Please fill all the fields correctly");
        log("Please fill all the fields correctly");

        _isLoading = false;
        notifyListeners();

        return null;
      } else {
        final hotelExistence = await _authRepositories.hotelExist(hotelId);

        if (!hotelExistence) {
          showErrorSnackBar(context, "auth_viewmodel: Hotel ID does not exist");
          log("auth_viewmodel: Hotel ID does not exist");

          _isLoading = false;
          notifyListeners();

          return null;
        } else {
          await _authRepositories.registerWithEmailAndPassword(
            context: context,
            name: name,
            email: email,
            password: password,
            hotelId: hotelId,
          );

          Navigator.of(
            context,
          ).pushNamedAndRemoveUntil(HomePage.routeName, (route) => false);

          log(
            currentUsermodel.userModel.toMap().toString(),
            name: 'User Model after login',
          );

          _isLoading = false;
          notifyListeners();
        }
      }
    } catch (e) {
      log(e.toString());
      showErrorSnackBar(context, e.toString());

      _isLoading = false;
      notifyListeners();
    }
  }

  void loginWithEmailAndPassword({
    required BuildContext context,
    required String email,
    required String password,
    required String hotelId,
  }) async {
    final currentUsermodel = Provider.of<CurrentUsermodel>(
      context,
      listen: false,
    );
    _isLoading = true;
    notifyListeners();

    try {
      if (email.isEmpty || password.isEmpty) {
        showErrorSnackBar(context, "Email and password cannot be empty");
        log("Email and password cannot be empty");

        _isLoading = false;
        notifyListeners();

        return null;
      }

      final hotelExistence = await _authRepositories.hotelExist(hotelId);

      if (!hotelExistence) {
        showErrorSnackBar(context, "auth_viewmodel: Hotel ID does not exist");
        log("auth_viewmodel: Hotel ID does not exist");

        _isLoading = false;
        notifyListeners();

        return null;
      } else {
        final userData = await _authRepositories.loginWithEmailAndPassword(
          context: context,
          email: email,
          password: password,
        );

        if (userData.id.isEmpty) {
          showErrorSnackBar(context, "Invalid email or password");

          _isLoading = false;
          notifyListeners();

          return null;
        }

        if (userData.isAdmin == true) {
          log(
            currentUsermodel.userModel.toMap().toString(),
            name: 'User Model after login',
          );

          Navigator.of(context).pushNamedAndRemoveUntil(
            AdminDashboardPage.routeName,
            (route) => false,
          );
        } else {
          log(
            currentUsermodel.userModel.toMap().toString(),
            name: 'User Model after login',
          );

          Navigator.of(
            context,
          ).pushNamedAndRemoveUntil(HomePage.routeName, (route) => false);
        }

        _isLoading = false;
        notifyListeners();
      }
    } catch (e) {
      log(e.toString());

      _isLoading = false;
      notifyListeners();
    }
  }
}

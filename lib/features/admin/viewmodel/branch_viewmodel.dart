// ignore_for_file: use_build_context_synchronously

import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:hotel_billing/core/utils.dart';
import 'package:hotel_billing/features/admin/repositories/branch_repositories.dart';
import 'package:hotel_billing/features/auth/repositories/auth_repositories.dart';

class BranchViewmodel with ChangeNotifier {
  final BranchRepositories _branchRepositories = BranchRepositories();
  final AuthRepositories _authRepositories = AuthRepositories();

  bool _isLoading = false;

  bool get isLoading => _isLoading;

  void addNewBranch({
    required BuildContext context,
    required String branchName,
    required String address,
    required String hotelId,
  }) async {
    _isLoading = true;
    notifyListeners();

    try {
      if (branchName.isEmpty || address.isEmpty || hotelId.isEmpty) {
        showErrorSnackBar(context, "Please fill all the fields correctly");
        log("Please fill all the fields correctly");

        _isLoading = false;
        notifyListeners();

        return;
      }

      if (await _authRepositories.hotelExist(hotelId)) {
        showErrorSnackBar(context, "Branch with this Hotel ID already exists");
        log("Branch with this Hotel ID already exists");

        _isLoading = false;
        notifyListeners();

        return;
      }

      await _branchRepositories.addNewBranch(
        branchName: branchName,
        address: address,
        hotelId: hotelId,
      );

      Navigator.of(context).pop();

      showSuccessSnackBar(context, "Branch added successfully");

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      log('Error adding new branch: $e');
      showErrorSnackBar(context, "Failed to add new branch: $e");

      _isLoading = false;
      notifyListeners();
    }
  }
}

// ignore_for_file: use_build_context_synchronously

import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:hotel_billing/core/utils.dart';
import 'package:hotel_billing/features/admin/repositories/menu_repositories.dart';

class MenuViewmodel with ChangeNotifier {
  final MenuRepositories _menuRepositories = MenuRepositories();

  Future<void> addNewCategory({
    required BuildContext context,
    required String categoryName,
    required String hotelId,
  }) async {
    try {
      if (categoryName.trim().isEmpty || hotelId.isEmpty) {
        showErrorSnackBar(context, "Category Name cannot be empty");
        log("Category Name cannot be empty");
      }

      await _menuRepositories.addNewCategory(
        categoryName: categoryName,
        hotelId: hotelId,
      );
    } catch (e) {
      log(e.toString());
    }
  }

  Future<void> addDishToCategory({
    required BuildContext context,
    required String hotelId,
    required String categoryId,
    required String dishName,
    required double dishPrice,
  }) async {
    try {
      if (dishName.trim().isEmpty || dishPrice <= 0) {
        showErrorSnackBar(context, "Please enter valid dish name and price");
        return;
      }

      await _menuRepositories.addDishToCategory(
        hotelId: hotelId,
        categoryId: categoryId,
        dishName: dishName.trim(),
        dishPrice: dishPrice,
      );

      showSuccessSnackBar(context, "Dish added successfully!");
    } catch (e) {
      log('Error adding dish: $e');
      showErrorSnackBar(context, "Failed to add dish. Please try again.");
    }
  }

  Future<void> editSingleDish({
    required BuildContext context,
    required String hotelId,
    required String categoryId,
    required String dishName,
    required double dishPrice,
  }) async {
    try {
      if (dishName.trim().isEmpty || dishPrice <= 0) {
        showErrorSnackBar(context, "Please enter valid dish name and price");
        return;
      }

      await _menuRepositories.editSingleDish(
        hotelId: hotelId,
        categoryId: categoryId,
        dishName: dishName,
        dishPrice: dishPrice,
      );

      showSuccessSnackBar(context, 'Changes made successfully!');
    } catch (e) {
      log(e.toString());
      showErrorSnackBar(context, e.toString());
    }
  }
}

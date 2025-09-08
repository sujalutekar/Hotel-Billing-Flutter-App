import 'package:flutter/material.dart';
import 'package:hotel_billing/features/home/model/cart_item.dart';
import 'package:hotel_billing/features/home/repositories/cart_repositories.dart';

class CartViewmodel with ChangeNotifier {
  final CartRepositories _cartRepositories = CartRepositories();
  final Map<String, CartItem> _itemsByName = {};

  List<CartItem> get items => _itemsByName.values.toList(growable: false);

  bool get isEmpty => _itemsByName.isEmpty;

  double get totalAmount => _itemsByName.values.fold(
    0.0,
    (sum, item) => sum + (item.dishPrice * item.quantity),
  );

  void addItem({required String dishName, required double dishPrice}) {
    if (_itemsByName.containsKey(dishName)) {
      _itemsByName[dishName]!.quantity += 1;
    } else {
      _itemsByName[dishName] = CartItem(
        dishName: dishName,
        dishPrice: dishPrice,
      );
    }
    notifyListeners();
  }

  void increment(String dishName) {
    if (_itemsByName.containsKey(dishName)) {
      _itemsByName[dishName]!.quantity += 1;
      notifyListeners();
    }
  }

  void decrement(String dishName) {
    if (_itemsByName.containsKey(dishName)) {
      final current = _itemsByName[dishName]!;
      if (current.quantity > 1) {
        current.quantity -= 1;
      } else {
        _itemsByName.remove(dishName);
      }
      notifyListeners();
    }
  }

  void remove(String dishName) {
    _itemsByName.remove(dishName);
    notifyListeners();
  }

  void clear() {
    _itemsByName.clear();
    notifyListeners();
  }

  Future<bool> submitOrder({
    required BuildContext context,
    required String hotelId,
  }) async {
    final itemsPayload = items.map((e) => e.toMap()).toList();
    final orderId = await _cartRepositories.submitOrder(
      hotelId: hotelId,
      items: itemsPayload,
      total: totalAmount,
    );

    if (orderId != null) {
      clear();
      return true;
    }
    return false;
  }
}

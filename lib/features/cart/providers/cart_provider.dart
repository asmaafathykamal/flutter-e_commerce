import 'package:flutter/material.dart';

import '../../products/models/product_model.dart';
import '../models/cart_item_model.dart';

class CartProvider extends ChangeNotifier {
  final List<CartItemModel> _cartItems = [];

  List<CartItemModel> get cartItems => _cartItems;

  double get totalPrice {
    double total = 0;

    for (final item in _cartItems) {
      total += item.totalPrice;
    }

    return total;
  }

  int get totalItems {
    int total = 0;

    for (final item in _cartItems) {
      total += item.quantity;
    }

    return total;
  }

  void addToCart(ProductModel product, {int quantity = 1}) {
    final index = _cartItems.indexWhere(
      (item) => item.product.id == product.id,
    );

    if (index != -1) {
      _cartItems[index].quantity += quantity;
    } else {
      _cartItems.add(CartItemModel(product: product, quantity: quantity));
    }

    notifyListeners();
  }

  void increaseQuantity(int productId) {
    final item = _cartItems.firstWhere((item) => item.product.id == productId);

    item.quantity++;

    notifyListeners();
  }

  void decreaseQuantity(int productId) {
    final item = _cartItems.firstWhere((item) => item.product.id == productId);

    if (item.quantity > 1) {
      item.quantity--;
    } else {
      removeFromCart(productId);
    }

    notifyListeners();
  }

  void removeFromCart(int productId) {
    _cartItems.removeWhere((item) => item.product.id == productId);

    notifyListeners();
  }

  void clearCart() {
    _cartItems.clear();

    notifyListeners();
  }
}

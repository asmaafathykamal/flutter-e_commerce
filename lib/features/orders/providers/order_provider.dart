import 'package:flutter/material.dart';

import '../../cart/models/cart_item_model.dart';
import '../models/order_model.dart';

class OrderProvider extends ChangeNotifier {
  final List<OrderModel> _orders = [];

  bool _isLoading = false;

  List<OrderModel> get orders => _orders;

  bool get isLoading => _isLoading;

  void setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void addOrder({
    required List<CartItemModel> items,
    required String customerName,
    required String phone,
    required String address,
    required String paymentMethod,
    required double totalPrice,
  }) {
    final order = OrderModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      items: List.from(items),
      customerName: customerName,
      phone: phone,
      address: address,
      paymentMethod: paymentMethod,
      totalPrice: totalPrice,
      status: "Pending",
      date: DateTime.now(),
    );

    _orders.add(order);

    notifyListeners();
  }

  void clearOrders() {
    _orders.clear();
    notifyListeners();
  }
}
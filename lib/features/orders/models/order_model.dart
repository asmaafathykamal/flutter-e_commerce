import '../../cart/models/cart_item_model.dart';

class OrderModel {
  final String id;
  final List<CartItemModel> items;
  final String customerName;
  final String phone;
  final String address;
  final String paymentMethod;
  final double totalPrice;
  final String status;
  final DateTime date;

  OrderModel({
    required this.id,
    required this.items,
    required this.customerName,
    required this.phone,
    required this.address,
    required this.paymentMethod,
    required this.totalPrice,
    required this.status,
    required this.date,
  });
}
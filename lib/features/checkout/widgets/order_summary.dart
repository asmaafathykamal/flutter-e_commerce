import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../cart/providers/cart_provider.dart';

class OrderSummary extends StatelessWidget {
  const OrderSummary({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();

    const shipping = 20.0;

    final total = cart.totalPrice + shipping;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _row("Items", cart.totalItems.toString()),

            const SizedBox(height: 10),

            _row("Subtotal", "\$${cart.totalPrice.toStringAsFixed(2)}"),

            const SizedBox(height: 10),

            _row("Shipping", "\$20.00"),

            const Divider(),

            _row("Total", "\$${total.toStringAsFixed(2)}", true),
          ],
        ),
      ),
    );
  }

  Widget _row(String title, String value, [bool total = false]) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
            fontWeight: total ? FontWeight.bold : FontWeight.w500,
            fontSize: total ? 18 : 15,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontWeight: total ? FontWeight.bold : FontWeight.w500,
            fontSize: total ? 18 : 15,
          ),
        ),
      ],
    );
  }
}

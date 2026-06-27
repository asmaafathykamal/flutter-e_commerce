import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../app/routes.dart';

import '../providers/cart_provider.dart';
import '../widgets/cart_item_card.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("My Cart"), centerTitle: true),

      body: cartProvider.cartItems.isEmpty
          ? const Center(
              child: Text("Your cart is empty", style: TextStyle(fontSize: 18)),
            )
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),

                    itemCount: cartProvider.cartItems.length,

                    itemBuilder: (context, index) {
                      final item = cartProvider.cartItems[index];

                      return CartItemCard(item: item);
                    },
                  ),
                ),

                Container(
                  padding: const EdgeInsets.all(16),

                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,

                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,

                        blurRadius: 8,

                        offset: Offset(0, -2),
                      ),
                    ],
                  ),

                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,

                        children: [
                          const Text(
                            "Total",

                            style: TextStyle(
                              fontSize: 18,

                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          Text(
                            "\$${cartProvider.totalPrice.toStringAsFixed(2)}",

                            style: const TextStyle(
                              fontSize: 18,

                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 16),

                      SizedBox(
                        width: double.infinity,

                        height: 50,

                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.pushNamed(context, Routes.checkout);
                          },

                          child: const Text("Proceed To Checkout"),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}

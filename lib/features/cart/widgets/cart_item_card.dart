import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/cart_item_model.dart';
import '../providers/cart_provider.dart';
import '../../../core/widgets/custom_network_image.dart';

class CartItemCard extends StatelessWidget {
  final CartItemModel item;

  const CartItemCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),

        child: Row(
          children: [
            SizedBox(
              width: 80,
              height: 80,

              child: CustomNetworkImage(imageUrl: item.product.thumbnail),
            ),

            const SizedBox(width: 12),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Text(
                    item.product.title,

                    maxLines: 1,

                    overflow: TextOverflow.ellipsis,

                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 6),

                  Text("\$${item.totalPrice.toStringAsFixed(2)}"),

                  Row(
                    children: [
                      IconButton(
                        onPressed: () {
                          cartProvider.decreaseQuantity(item.product.id);
                        },

                        icon: const Icon(Icons.remove_circle_outline),
                      ),

                      Text(item.quantity.toString()),

                      IconButton(
                        onPressed: () {
                          cartProvider.increaseQuantity(item.product.id);
                        },

                        icon: const Icon(Icons.add_circle_outline),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            IconButton(
              onPressed: () {
                cartProvider.removeFromCart(item.product.id);
              },

              icon: const Icon(Icons.delete_outline, color: Colors.red),
            ),
          ],
        ),
      ),
    );
  }
}

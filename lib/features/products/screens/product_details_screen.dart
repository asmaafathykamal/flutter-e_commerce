import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/product_model.dart';

import '../widgets/add_to_cart_button.dart';
import '../widgets/product_image_slider.dart';
import '../widgets/product_price.dart';
import '../widgets/quantity_selector.dart';

import '../../cart/providers/cart_provider.dart';
import '../../favorites/providers/favorites_provider.dart';

class ProductDetailsScreen extends StatefulWidget {
  final ProductModel product;

  const ProductDetailsScreen({super.key, required this.product});

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  int quantity = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.all(16),
        child: AddToCartButton(
          onPressed: widget.product.inStock
              ? () {
                  context.read<CartProvider>().addToCart(
                    widget.product,
                    quantity: quantity,
                  );

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("$quantity item(s) added to cart")),
                  );
                }
              : null,
        ),
      ),

      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 350,
            pinned: true,
            actions: [
              Consumer<FavoritesProvider>(
                builder: (context, favorites, child) {
                  final isFavorite = favorites.isFavorite(widget.product.id);

                  return IconButton(
                    onPressed: () {
                      favorites.toggleFavorite(widget.product);
                    },
                    icon: Icon(
                      isFavorite ? Icons.favorite : Icons.favorite_border,
                      color: Colors.red,
                    ),
                  );
                },
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: ProductImageSlider(images: widget.product.images),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.product.title,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 20),

                      const SizedBox(width: 5),

                      Text(widget.product.rating.toStringAsFixed(1)),

                      const Spacer(),

                      Text(widget.product.brand),
                    ],
                  ),

                  const SizedBox(height: 20),

                  ProductPrice(product: widget.product),

                  const SizedBox(height: 20),

                  const Text(
                    "Quantity",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 10),

                  QuantitySelector(
                    quantity: quantity,
                    onIncrease: () {
                      setState(() {
                        quantity++;
                      });
                    },
                    onDecrease: () {
                      if (quantity > 1) {
                        setState(() {
                          quantity--;
                        });
                      }
                    },
                  ),

                  const SizedBox(height: 25),

                  const Text(
                    "Description",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    widget.product.description,
                    style: const TextStyle(height: 1.6),
                  ),

                  const SizedBox(height: 25),

                  Row(
                    children: [
                      const Icon(Icons.inventory_2_outlined),

                      const SizedBox(width: 8),

                      Text(
                        widget.product.inStock
                            ? "In Stock (${widget.product.stock})"
                            : "Out of Stock",
                        style: TextStyle(
                          color: widget.product.inStock
                              ? Colors.green
                              : Colors.red,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 80),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

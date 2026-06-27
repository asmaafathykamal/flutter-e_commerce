import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:provider/provider.dart';

import '../../../app/routes.dart';

import '../../products/models/product_model.dart';
import '../../products/widgets/product_card.dart';

import '../../favorites/providers/favorites_provider.dart';

class ProductGrid extends StatelessWidget {
  final List<ProductModel> products;

  const ProductGrid({super.key, required this.products});

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: const EdgeInsets.all(16),

      sliver: SliverMasonryGrid.count(
        crossAxisCount: 2,

        mainAxisSpacing: 16,

        crossAxisSpacing: 16,

        childCount: products.length,

        itemBuilder: (context, index) {
          final product = products[index];

          return Consumer<FavoritesProvider>(
            builder: (context, favorites, child) {
              return ProductCard(
                product: product,

                isFavorite: favorites.isFavorite(product.id),

                onFavorite: () {
                  favorites.toggleFavorite(product);
                },

                onTap: () {
                  Navigator.pushNamed(
                    context,

                    Routes.productDetails,

                    arguments: product,
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}

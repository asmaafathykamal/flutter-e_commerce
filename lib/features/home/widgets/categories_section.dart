import 'package:flutter/material.dart';

import '../../products/models/category_model.dart';
import 'category_card.dart';

class CategoriesSection extends StatelessWidget {
  final List<CategoryModel> categories;
  final Function(String) onCategoryTap;

  const CategoriesSection({
    super.key,
    required this.categories,
    required this.onCategoryTap,
  });

  IconData _getCategoryIcon(String slug) {
    switch (slug.toLowerCase()) {
      case "smartphones":
        return Icons.phone_android;

      case "laptops":
        return Icons.laptop;

      case "tablets":
        return Icons.tablet_mac;

      case "mobile-accessories":
        return Icons.headphones;

      case "beauty":
        return Icons.face;

      case "fragrances":
        return Icons.local_florist;

      case "furniture":
        return Icons.chair;

      case "groceries":
        return Icons.shopping_basket;

      case "home-decoration":
        return Icons.home;

      case "kitchen-accessories":
        return Icons.kitchen;

      case "mens-watches":
      case "womens-watches":
        return Icons.watch;

      case "sports-accessories":
        return Icons.sports_soccer;

      case "vehicle":
        return Icons.directions_car;

      case "motorcycle":
        return Icons.two_wheeler;

      case "skin-care":
        return Icons.spa;

      case "sunglasses":
        return Icons.sunny;

      case "womens-jewellery":
        return Icons.diamond;

      default:
        return Icons.category;
    }
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return SizedBox(
          height: 150,

          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16),

            scrollDirection: Axis.horizontal,

            itemCount: categories.length,

            itemBuilder: (context, index) {
              final category = categories[index];

              return CategoryCard(
                title: category.name,

                icon: _getCategoryIcon(category.slug),

                onTap: () {
                  onCategoryTap(category.slug);
                },
              );
            },
          ),
        );
      },
    );
  }
}

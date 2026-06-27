import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../app/routes.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/app_error_widget.dart';
import '../../../core/widgets/loading_widget.dart';

import '../../products/providers/product_provider.dart';
import '../../cart/providers/cart_provider.dart';
import '../../favorites/providers/favorites_provider.dart';

import '../widgets/categories_section.dart';
import '../widgets/product_grid.dart';
import '../widgets/search_bar_widget.dart';
import '../widgets/section_title.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      final provider = context.read<ProductProvider>();

      provider.getProducts();
      provider.getCategories();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ================= APP BAR =================
      appBar: AppBar(
        elevation: 0,

        backgroundColor: AppColors.primary,

        foregroundColor: AppColors.white,

        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(24),
            bottomRight: Radius.circular(24),
          ),
        ),

        title: const Text(
          'Nova Store',

          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
          ),
        ),

        centerTitle: true,

        actions: [
          // ================= PROFILE =================
          Container(
            margin: const EdgeInsets.only(right: 4),

            decoration: BoxDecoration(
              color: AppColors.white.withOpacity(0.15),

              shape: BoxShape.circle,
            ),

            child: IconButton(
              onPressed: () {
                Navigator.pushNamed(context, Routes.profile);
              },

              icon: const Icon(Icons.person_outline),
            ),
          ),

          // ================= FAVORITES =================
          Consumer<FavoritesProvider>(
            builder: (context, favorites, child) {
              final bool hasFavorites = favorites.favorites.isNotEmpty;

              return Stack(
                alignment: Alignment.center,

                children: [
                  Container(
                    margin: const EdgeInsets.only(right: 8),

                    decoration: BoxDecoration(
                      color: AppColors.white.withOpacity(0.15),

                      shape: BoxShape.circle,
                    ),

                    child: IconButton(
                      onPressed: () {
                        Navigator.pushNamed(context, Routes.favorites);
                      },

                      icon: Icon(
                        hasFavorites ? Icons.favorite : Icons.favorite_border,

                        color: hasFavorites ? AppColors.error : AppColors.white,
                      ),
                    ),
                  ),

                  // ================= FAVORITES BADGE =================
                  if (hasFavorites)
                    Positioned(
                      right: 3,
                      top: 5,

                      child: Container(
                        padding: const EdgeInsets.all(5),

                        decoration: const BoxDecoration(
                          color: AppColors.error,

                          shape: BoxShape.circle,
                        ),

                        child: Text(
                          favorites.favorites.length.toString(),

                          style: const TextStyle(
                            color: AppColors.white,

                            fontSize: 10,

                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                ],
              );
            },
          ),

          // ================= CART =================
          Consumer<CartProvider>(
            builder: (context, cart, child) {
              return Stack(
                alignment: Alignment.center,

                children: [
                  Container(
                    margin: const EdgeInsets.only(right: 12),

                    decoration: BoxDecoration(
                      color: AppColors.white.withOpacity(0.15),

                      shape: BoxShape.circle,
                    ),

                    child: IconButton(
                      onPressed: () {
                        Navigator.pushNamed(context, Routes.cart);
                      },

                      icon: const Icon(Icons.shopping_cart_outlined),
                    ),
                  ),

                  // ================= CART BADGE =================
                  if (cart.totalItems > 0)
                    Positioned(
                      right: 8,
                      top: 5,

                      child: Container(
                        padding: const EdgeInsets.all(5),

                        decoration: const BoxDecoration(
                          color: AppColors.error,

                          shape: BoxShape.circle,
                        ),

                        child: Text(
                          cart.totalItems.toString(),

                          style: const TextStyle(
                            color: AppColors.white,

                            fontSize: 10,

                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ],
      ),

      // ================= BODY =================
      body: Consumer<ProductProvider>(
        builder: (context, provider, child) {
          // ================= INITIAL LOADING =================
          if (provider.isLoading && provider.products.isEmpty) {
            return const LoadingWidget();
          }

          // ================= ERROR =================
          if (provider.error != null && provider.products.isEmpty) {
            return AppErrorWidget(
              message: provider.error!,

              onRetry: provider.getProducts,
            );
          }

          // ================= CONTENT =================
          return RefreshIndicator(
            onRefresh: provider.getProducts,

            child: CustomScrollView(
              physics: const AlwaysScrollableScrollPhysics(),

              slivers: [
                // ================= SEARCH =================
                SliverToBoxAdapter(
                  child: SearchBarWidget(
                    onChanged: (value) {
                      provider.searchProducts(value);
                    },
                  ),
                ),

                const SliverToBoxAdapter(child: SizedBox(height: 10)),

                // ================= CATEGORIES TITLE =================
                const SliverToBoxAdapter(
                  child: SectionTitle(title: 'Categories'),
                ),

                // ================= CATEGORIES =================
                SliverToBoxAdapter(
                  child: CategoriesSection(
                    categories: provider.categories,

                    onCategoryTap: (category) {
                      provider.getProductsByCategory(category);
                    },
                  ),
                ),

                // ================= PRODUCTS TITLE =================
                const SliverToBoxAdapter(
                  child: SectionTitle(title: 'Popular Products'),
                ),

                // ================= PRODUCTS =================
                if (provider.products.isEmpty)
                  const SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.all(32),

                      child: Center(
                        child: Text(
                          'No products found',

                          style: TextStyle(
                            color: AppColors.textPrimary,

                            fontSize: 18,

                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  )
                else
                  ProductGrid(products: provider.products),

                const SliverToBoxAdapter(child: SizedBox(height: 20)),
              ],
            ),
          );
        },
      ),
    );
  }
}

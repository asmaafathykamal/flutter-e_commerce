import 'package:flutter/material.dart';

import '../features/auth/screens/login_screen.dart';
import '../features/auth/screens/register_screen.dart';

import '../features/home/screens/home_screen.dart';
import '../features/products/models/product_model.dart';
import '../features/products/screens/product_details_screen.dart';
import '../features/splash/screens/splash_screen.dart';
import '../features/cart/screens/cart_screen.dart';
import '../features/favorites/screens/favorites_screen.dart';
import '../features/checkout/screens/checkout_screen.dart';
import '../features/profile/screens/profile_screen.dart';

class Routes {
  static const splash = "/";

  static const login = "/login";

  static const register = "/register";

  static const home = "/home";

  static const profile = "/profile";

  static const productDetails = "/product-details";

  static const cart = "/cart";

  static const favorites = "/favorites";

  static const checkout = "/checkout";
}

class AppRoutes {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());

      case Routes.login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());

      case Routes.register:
        return MaterialPageRoute(builder: (_) => const RegisterScreen());

      case Routes.home:
        return MaterialPageRoute(builder: (_) => const HomeScreen());

      case Routes.profile:
        return MaterialPageRoute(builder: (_) => const ProfileScreen());

      case Routes.productDetails:
        final product = settings.arguments as ProductModel;

        return MaterialPageRoute(
          builder: (_) => ProductDetailsScreen(product: product),
        );

      case Routes.cart:
        return MaterialPageRoute(builder: (_) => const CartScreen());

      case Routes.favorites:
        return MaterialPageRoute(builder: (_) => const FavoritesScreen());

      case Routes.checkout:
        return MaterialPageRoute(builder: (_) => const CheckoutScreen());

      default:
        return MaterialPageRoute(
          builder: (_) =>
              const Scaffold(body: Center(child: Text("Page Not Found"))),
        );
    }
  }
}

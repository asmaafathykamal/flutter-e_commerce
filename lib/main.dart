import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'firebase_options.dart';
import 'app/app.dart';

import 'features/auth/providers/auth_provider.dart';
import 'features/products/providers/product_provider.dart';
import 'features/cart/providers/cart_provider.dart';
import 'features/favorites/providers/favorites_provider.dart';
import 'features/orders/providers/order_provider.dart';



Future<void> main() async {

  WidgetsFlutterBinding.ensureInitialized();


  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );


  runApp(

    MultiProvider(

      providers: [

        ChangeNotifierProvider(
          create: (_) => AuthProvider(),
        ),


        ChangeNotifierProvider(
          create: (_) => ProductProvider(),
        ),


        ChangeNotifierProvider(
          create: (_) => CartProvider(),
        ),


        ChangeNotifierProvider(
          create: (_) => FavoritesProvider(),
        ),


        ChangeNotifierProvider(
          create: (_) => OrderProvider(),
        ),

      ],


      child: const TechStoreApp(),

    ),

  );

}
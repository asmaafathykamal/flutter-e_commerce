import 'package:flutter/material.dart';

import 'routes.dart';
import 'theme.dart';

class TechStoreApp extends StatelessWidget {
  const TechStoreApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: 'Tech Store',

      theme: AppTheme.lightTheme,

      themeMode: ThemeMode.light,

      initialRoute: Routes.splash,

      onGenerateRoute: AppRoutes.generateRoute,
    );
  }
}
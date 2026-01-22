import 'package:flutter/material.dart';
import 'package:myapp/src/core/app_router.dart';
import 'package:myapp/src/core/theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'StoreEZ',
      theme: AppTheme.lightTheme,
      routerConfig: AppRouter.router,
    );
  }
}

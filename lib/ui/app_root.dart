import 'package:flutter/material.dart';

import '../screens/products_page.dart';

class AppRoot extends StatelessWidget {
  const AppRoot({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Produtos App',
      theme: ThemeData(useMaterial3: true),
      home: const ProductsPage(),
    );
  }
}

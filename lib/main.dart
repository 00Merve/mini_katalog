import 'package:flutter/material.dart';
import 'screens/cart_page.dart';
import 'screens/catalog_home_page.dart';
import 'screens/product_detail_page.dart';

void main() {
  runApp(const MiniKatalogApp());
}

class MiniKatalogApp extends StatelessWidget {
  const MiniKatalogApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mini Katalog',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.indigo,
        scaffoldBackgroundColor: const Color(0xFFF6F7FB),
      ),
      home: const CatalogHomePage(),
      routes: {
        ProductDetailPage.routeName: (_) => const ProductDetailPage(),
        CartPage.routeName: (_) => const CartPage(),
      },
    );
  }
}
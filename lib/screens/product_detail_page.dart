import 'package:flutter/material.dart';
import '../models/product.dart';

class ProductDetailArguments {
  final Product product;
  final bool isFavorite;
  final int cartQuantity;
  final VoidCallback onToggleFavorite;
  final VoidCallback onAddToCart;

  const ProductDetailArguments({
    required this.product,
    required this.isFavorite,
    required this.cartQuantity,
    required this.onToggleFavorite,
    required this.onAddToCart,
  });
}

class ProductDetailPage extends StatefulWidget {
  static const String routeName = '/product-detail';

  const ProductDetailPage({super.key});

  @override
  State<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  late ProductDetailArguments _args;
  late bool _isFavorite;
  late int _cartQty;
  bool _initialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initialized) {
      _args =
          ModalRoute.of(context)!.settings.arguments as ProductDetailArguments;
      _isFavorite = _args.isFavorite;
      _cartQty = _args.cartQuantity;
      _initialized = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    final product = _args.product;

    return Scaffold(
      appBar: AppBar(
        title: Text(product.name),
        actions: [
          IconButton(
            icon: Icon(
              _isFavorite ? Icons.favorite : Icons.favorite_border,
              color: _isFavorite ? Colors.red : null,
            ),
            onPressed: () {
              _args.onToggleFavorite();
              setState(() {
                _isFavorite = !_isFavorite;
              });
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 260,
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFF1F3F8),
                borderRadius: BorderRadius.circular(16),
              ),
              child: product.imageUrl.isEmpty
                  ? const Icon(Icons.shopping_bag_outlined, size: 64)
                  : Image.network(
                      product.imageUrl,
                      fit: BoxFit.contain,
                      errorBuilder: (_, _, _) => const Icon(
                        Icons.shopping_bag_outlined,
                        size: 64,
                      ),
                    ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Chip(label: Text(product.category)),
                Text(
                  '${product.price.toStringAsFixed(0)} TL',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.star, color: Colors.amber, size: 18),
                const SizedBox(width: 4),
                Text(product.rating.toStringAsFixed(1)),
                const SizedBox(width: 16),
                Text(
                  'Stok: ${product.stock} adet',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
            const SizedBox(height: 20),
            Text(
              'Ürün Tanıtımı',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surfaceContainerLowest,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: Theme.of(context)
                      .colorScheme
                      .outlineVariant
                      .withValues(alpha: 0.6),
                ),
              ),
              child: Text(
                product.description,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      height: 1.5,
                    ),
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () {
                  _args.onAddToCart();
                  setState(() {
                    _cartQty += 1;
                  });
                },
                icon: const Icon(Icons.add_shopping_cart),
                label: Text(
                  _cartQty > 0
                      ? 'Sepete Ekle (Sepette: $_cartQty)'
                      : 'Sepete Ekle',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
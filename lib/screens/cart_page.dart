import 'package:flutter/material.dart';
import 'package:mini_katalog/models/product.dart';

class CartPageArguments {
  final List<Product> products;
  final Map<String, int> cart;
  final void Function(String productId, int delta) onChangeQty;
  final VoidCallback onClearCart;

  const CartPageArguments({
    required this.products,
    required this.cart,
    required this.onChangeQty,
    required this.onClearCart,
  });
}

class CartPage extends StatefulWidget {
  static const String routeName = '/cart';

  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  late CartPageArguments _args;
  late Map<String, int> _localCart;
  bool _initialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initialized) {
      _args = ModalRoute.of(context)!.settings.arguments as CartPageArguments;
      _localCart = Map<String, int>.from(_args.cart);
      _initialized = true;
    }
  }

  int get _totalCount =>
      _localCart.values.fold(0, (sum, count) => sum + count);

  double _totalPrice(List<Product> products) {
    double sum = 0;
    for (final entry in _localCart.entries) {
      final product = products.firstWhere((p) => p.id == entry.key);
      sum += product.price * entry.value;
    }
    return sum;
  }

  @override
  Widget build(BuildContext context) {
    final entries = _localCart.entries.toList();
    final totalPrice = _totalPrice(_args.products);

    return Scaffold(
      appBar: AppBar(
        title: Text('Sepetim ($_totalCount ürün)'),
        actions: [
          if (entries.isNotEmpty)
            TextButton(
              onPressed: () {
                _args.onClearCart();
                setState(() {
                  _localCart.clear();
                });
              },
              child: const Text('Temizle'),
            ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: entries.isEmpty
                ? const Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.shopping_bag_outlined, size: 48),
                        SizedBox(height: 10),
                        Text('Sepetin şu an boş.'),
                      ],
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: entries.length,
                    separatorBuilder: (_, _) => const Divider(),
                    itemBuilder: (context, index) {
                      final entry = entries[index];
                      final product = _args.products
                          .firstWhere((p) => p.id == entry.key);
                      final lineTotal = product.price * entry.value;

                      return ListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Text(
                          product.name,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        subtitle: Text(
                          '${product.price.toStringAsFixed(0)} TL × ${entry.value} = ${lineTotal.toStringAsFixed(0)} TL',
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.remove_circle_outline),
                              onPressed: () {
                                _args.onChangeQty(product.id, -1);
                                setState(() {
                                  final next = (_localCart[product.id] ?? 0) - 1;
                                  if (next <= 0) {
                                    _localCart.remove(product.id);
                                  } else {
                                    _localCart[product.id] = next;
                                  }
                                });
                              },
                            ),
                            Text(
                              '${entry.value}',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.add_circle_outline),
                              onPressed: () {
                                _args.onChangeQty(product.id, 1);
                                setState(() {
                                  _localCart[product.id] =
                                      (_localCart[product.id] ?? 0) + 1;
                                });
                              },
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surface,
              border: Border(
                top: BorderSide(
                  color: Theme.of(context).colorScheme.outlineVariant,
                ),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Genel Toplam',
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                    ),
                    Text(
                      '${totalPrice.toStringAsFixed(0)} TL',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                SizedBox(
                  height: 48,
                  child: FilledButton(
                    onPressed: entries.isEmpty
                        ? null
                        : () {
                            _args.onClearCart();
                            setState(() {
                              _localCart.clear();
                            });
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Sipariş alındı! Toplam: ${totalPrice.toStringAsFixed(0)} TL',
                                ),
                              ),
                            );
                            Navigator.pop(context);
                          },
                    child: const Text('Siparişi Onayla'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
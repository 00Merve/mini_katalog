import 'package:flutter/material.dart';
import '../data/products_data.dart';
import '../models/product.dart';
import 'cart_page.dart';
import 'product_detail_page.dart';

enum SortOption {
  defaultOrder,
  priceAsc,
  priceDesc,
}

class CatalogHomePage extends StatefulWidget {
  const CatalogHomePage({super.key});

  @override
  State<CatalogHomePage> createState() => _CatalogHomePageState();
}

class _CatalogHomePageState extends State<CatalogHomePage> {
  late final List<Product> _products;

  final List<String> _categories = const [
    'Tümü',
    'Elektronik',
    'Aksesuar',
    'Ev & Yaşam',
  ];

  final Set<String> _favorites = {};
  final Map<String, int> _cart = {};
  String _selectedCategory = 'Tümü';
  String _searchQuery = '';
  bool _onlyFavorites = false;
  SortOption _sortOption = SortOption.defaultOrder;

  @override
  void initState() {
    super.initState();
    _products = ProductsData.loadProducts();
  }

  int get _totalCartCount =>
      _cart.values.fold(0, (sum, count) => sum + count);

  double get _totalCartPrice {
    double total = 0;
    for (final entry in _cart.entries) {
      final product = _products.firstWhere((p) => p.id == entry.key);
      total += product.price * entry.value;
    }
    return total;
  }

  List<Product> get _visibleProducts {
    final filtered = _products.where((product) {
      final matchesCategory =
          _selectedCategory == 'Tümü' || product.category == _selectedCategory;
      final q = _searchQuery.trim().toLowerCase();
      final matchesSearch = q.isEmpty ||
          product.name.toLowerCase().contains(q) ||
          product.category.toLowerCase().contains(q) ||
          product.description.toLowerCase().contains(q);
      final matchesFav = !_onlyFavorites || _favorites.contains(product.id);
      return matchesCategory && matchesSearch && matchesFav;
    }).toList();

    if (_sortOption == SortOption.priceAsc) {
      filtered.sort((a, b) => a.price.compareTo(b.price));
    } else if (_sortOption == SortOption.priceDesc) {
      filtered.sort((a, b) => b.price.compareTo(a.price));
    }
    return filtered;
  }

  void _toggleFavorite(String productId) {
    setState(() {
      if (_favorites.contains(productId)) {
        _favorites.remove(productId);
      } else {
        _favorites.add(productId);
      }
    });
  }

  void _addToCart(Product product) {
    setState(() {
      _cart[product.id] = (_cart[product.id] ?? 0) + 1;
    });
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${product.name} sepete eklendi.'),
        duration: const Duration(milliseconds: 900),
      ),
    );
  }

  void _changeCartQty(String productId, int delta) {
    setState(() {
      final next = (_cart[productId] ?? 0) + delta;
      if (next <= 0) {
        _cart.remove(productId);
      } else {
        _cart[productId] = next;
      }
    });
  }

  void _clearCart() {
    setState(() {
      _cart.clear();
    });
  }

  void _openProductDetail(Product product) {
    Navigator.pushNamed(
      context,
      ProductDetailPage.routeName,
      arguments: ProductDetailArguments(
        product: product,
        isFavorite: _favorites.contains(product.id),
        cartQuantity: _cart[product.id] ?? 0,
        onToggleFavorite: () => _toggleFavorite(product.id),
        onAddToCart: () => _addToCart(product),
      ),
    );
  }

  void _openCartPage() {
    Navigator.pushNamed(
      context,
      CartPage.routeName,
      arguments: CartPageArguments(
        products: _products,
        cart: _cart,
        onChangeQty: _changeCartQty,
        onClearCart: _clearCart,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final items = _visibleProducts;

    return Scaffold(
      appBar: AppBar(
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Mini Katalog', style: TextStyle(fontWeight: FontWeight.bold)),
            Text('Keşfet & Sepet', style: TextStyle(fontSize: 12)),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Sadece Favoriler',
            icon: Icon(
              _onlyFavorites ? Icons.favorite : Icons.favorite_border,
              color: _onlyFavorites ? Colors.red : null,
            ),
            onPressed: () {
              setState(() {
                _onlyFavorites = !_onlyFavorites;
              });
            },
          ),
          PopupMenuButton<SortOption>(
            tooltip: 'Sırala',
            icon: const Icon(Icons.sort),
            initialValue: _sortOption,
            onSelected: (option) {
              setState(() {
                _sortOption = option;
              });
            },
            itemBuilder: (_) => const [
              PopupMenuItem(
                value: SortOption.defaultOrder,
                child: Text('Varsayılan Sıra'),
              ),
              PopupMenuItem(
                value: SortOption.priceAsc,
                child: Text('Fiyat: Düşükten Yükseğe'),
              ),
              PopupMenuItem(
                value: SortOption.priceDesc,
                child: Text('Fiyat: Yüksekten Düşüğe'),
              ),
            ],
          ),
          IconButton(
            tooltip: 'Sepet Sayfası',
            icon: Badge(
              isLabelVisible: _totalCartCount > 0,
              label: Text('$_totalCartCount'),
              child: const Icon(Icons.shopping_bag_outlined),
            ),
            onPressed: _openCartPage,
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Container(
              color: Theme.of(context).colorScheme.surface,
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 10),
              child: Column(
                children: [
                  TextField(
                    decoration: InputDecoration(
                      hintText: 'Ürün, kategori veya açıklama ara...',
                      prefixIcon: const Icon(Icons.search),
                      suffixIcon: _searchQuery.isEmpty
                          ? null
                          : IconButton(
                              icon: const Icon(Icons.clear),
                              onPressed: () {
                                setState(() {
                                  _searchQuery = '';
                                });
                              },
                            ),
                      filled: true,
                      fillColor: const Color(0xFFF1F3F8),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    onChanged: (value) {
                      setState(() {
                        _searchQuery = value;
                      });
                    },
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    height: 40,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: _categories.length,
                      separatorBuilder: (_, _) => const SizedBox(width: 8),
                      itemBuilder: (context, index) {
                        final cat = _categories[index];
                        final selected = _selectedCategory == cat;
                        return ChoiceChip(
                          label: Text(cat),
                          selected: selected,
                          onSelected: (_) {
                            setState(() {
                              _selectedCategory = cat;
                            });
                          },
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 10),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(14),
                    child: Container(
                      height: 92,
                      width: double.infinity,
                      color: Theme.of(context).colorScheme.primaryContainer,
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          Image.network(
                            ProductsData.bannerUrl,
                            fit: BoxFit.cover,
                            errorBuilder: (_, _, _) => const SizedBox.shrink(),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 14),
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  Colors.black.withValues(alpha: 0.65),
                                  Colors.black.withValues(alpha: 0.25),
                                ],
                              ),
                            ),
                            alignment: Alignment.centerLeft,
                            child: const Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'HAFTANIN SEÇKİLERİ',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 15,
                                  ),
                                ),
                                SizedBox(height: 2),
                                Text(
                                  'Elektronik, Aksesuar ve Ev & Yaşam ürünleri',
                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(14, 10, 14, 6),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '${items.length} ürün listeleniyor',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                  ),
                  if (_totalCartCount > 0)
                    TextButton.icon(
                      onPressed: _openCartPage,
                      icon: const Icon(Icons.shopping_bag, size: 16),
                      label: Text(
                        'Sepet: ${_totalCartPrice.toStringAsFixed(0)} TL',
                      ),
                    ),
                ],
              ),
            ),
          ),
          if (items.isEmpty)
            SliverFillRemaining(
              hasScrollBody: false,
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.search_off, size: 42),
                    const SizedBox(height: 8),
                    const Text('Filtrelere uygun ürün bulunamadı.'),
                    const SizedBox(height: 10),
                    OutlinedButton(
                      onPressed: () {
                        setState(() {
                          _selectedCategory = 'Tümü';
                          _searchQuery = '';
                          _onlyFavorites = false;
                          _sortOption = SortOption.defaultOrder;
                        });
                      },
                      child: const Text('Filtreleri Sıfırla'),
                    ),
                  ],
                ),
              ),
            )
          else
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(12, 4, 12, 24),
              sliver: SliverGrid(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  childAspectRatio: 0.68,
                ),
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final product = items[index];
                    final isFav = _favorites.contains(product.id);
                    final inCart = _cart[product.id] ?? 0;

                    return Card(
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                        side: BorderSide(
                          color: Theme.of(context)
                              .colorScheme
                              .outlineVariant
                              .withValues(alpha: 0.6),
                        ),
                      ),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(16),
                        onTap: () => _openProductDetail(product),
                        child: Padding(
                          padding: const EdgeInsets.all(10),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      product.badge,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontSize: 11,
                                        fontWeight: FontWeight.w600,
                                        color: Theme.of(context)
                                            .colorScheme
                                            .primary,
                                      ),
                                    ),
                                  ),
                                  const Icon(
                                    Icons.star,
                                    size: 14,
                                    color: Colors.amber,
                                  ),
                                  const SizedBox(width: 2),
                                  Text(
                                    product.rating.toStringAsFixed(1),
                                    style: const TextStyle(fontSize: 12),
                                  ),
                                  InkWell(
                                    onTap: () => _toggleFavorite(product.id),
                                    child: Padding(
                                      padding: const EdgeInsets.only(left: 4),
                                      child: Icon(
                                        isFav
                                            ? Icons.favorite
                                            : Icons.favorite_border,
                                        size: 18,
                                        color: isFav ? Colors.red : null,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Container(
                                height: 76,
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFF1F3F8),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                clipBehavior: Clip.antiAlias,
                                child: product.imageUrl.isEmpty
                                    ? const Icon(Icons.shopping_bag_outlined,
                                        size: 28)
                                    : Image.network(
                                        product.imageUrl,
                                        fit: BoxFit.contain,
                                        errorBuilder: (_, _, _) => const Icon(
                                          Icons.shopping_bag_outlined,
                                          size: 28,
                                        ),
                                      ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                product.name,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                product.category,
                                style: TextStyle(
                                  fontSize: 11,
                                  color: Theme.of(context)
                                      .colorScheme
                                      .onSurfaceVariant,
                                ),
                              ),
                              const Spacer(),
                              Text(
                                '${product.price.toStringAsFixed(0)} TL',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                  color: Theme.of(context).colorScheme.primary,
                                ),
                              ),
                              const SizedBox(height: 6),
                              SizedBox(
                                width: double.infinity,
                                child: FilledButton.tonal(
                                  style: FilledButton.styleFrom(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 6,
                                    ),
                                    visualDensity: VisualDensity.compact,
                                  ),
                                  onPressed: () => _addToCart(product),
                                  child: Text(
                                    inCart > 0
                                        ? 'Sepette ($inCart)'
                                        : 'Sepete Ekle',
                                    style: const TextStyle(fontSize: 12),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                  childCount: items.length,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
enum SortOption { defaultOrder, priceAsc, priceDesc }

class Product {
  final String id;
  final String name;
  final String category;
  final double price;
  final double rating;
  final int stock;
  final String badge;
  final String imageUrl;
  final String description;

  const Product({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.rating,
    required this.stock,
    required this.badge,
    required this.imageUrl,
    required this.description,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'].toString(),
      name: json['name'] as String,
      category: json['category'] as String,
      price: (json['price'] as num).toDouble(),
      rating: (json['rating'] as num?)?.toDouble() ?? 4.5,
      stock: (json['stock'] as num?)?.toInt() ?? 10,
      badge: (json['badge'] as String?) ?? 'Öne Çıkan',
      imageUrl: (json['imageUrl'] as String?) ?? '',
      description: json['description'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'category': category,
      'price': price,
      'rating': rating,
      'stock': stock,
      'badge': badge,
      'imageUrl': imageUrl,
      'description': description,
    };
  }
}
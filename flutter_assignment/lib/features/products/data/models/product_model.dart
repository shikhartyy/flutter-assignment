import '../../domain/entities/product.dart';

/// Data-layer model that knows how to (de)serialize a [Product] to/from JSON.
///
/// Kept separate from the domain entity so JSON concerns never leak into the
/// domain. Manual mapping (no codegen) keeps the build simple and analyzer
/// output clean.
class ProductModel extends Product {
  const ProductModel({
    required super.id,
    required super.title,
    required super.description,
    required super.price,
    required super.discountPercentage,
    required super.rating,
    required super.stock,
    required super.brand,
    required super.category,
    required super.thumbnail,
    required super.images,
  });

  /// Wraps a domain [Product] so it can be serialized (e.g. for the wishlist
  /// and offline cache).
  factory ProductModel.fromEntity(Product p) => ProductModel(
        id: p.id,
        title: p.title,
        description: p.description,
        price: p.price,
        discountPercentage: p.discountPercentage,
        rating: p.rating,
        stock: p.stock,
        brand: p.brand,
        category: p.category,
        thumbnail: p.thumbnail,
        images: p.images,
      );

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: _toInt(json['id']),
      title: (json['title'] ?? '') as String,
      description: (json['description'] ?? '') as String,
      price: _toDouble(json['price']),
      discountPercentage: _toDouble(json['discountPercentage']),
      rating: _toDouble(json['rating']),
      stock: _toInt(json['stock']),
      brand: (json['brand'] ?? 'Unknown') as String,
      category: (json['category'] ?? '') as String,
      thumbnail: (json['thumbnail'] ?? '') as String,
      images: (json['images'] as List<dynamic>? ?? const [])
          .map((e) => e.toString())
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'description': description,
        'price': price,
        'discountPercentage': discountPercentage,
        'rating': rating,
        'stock': stock,
        'brand': brand,
        'category': category,
        'thumbnail': thumbnail,
        'images': images,
      };

  static int _toInt(dynamic value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    return int.tryParse('$value') ?? 0;
  }

  static double _toDouble(dynamic value) {
    if (value is double) return value;
    if (value is num) return value.toDouble();
    return double.tryParse('$value') ?? 0.0;
  }
}

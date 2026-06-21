import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../../products/data/models/product_model.dart';

/// Persists wishlisted products as a JSON array in [SharedPreferences].
///
/// Whole products (not just ids) are stored so the wishlist screen renders
/// instantly and works offline without re-fetching from the API.
abstract class WishlistLocalDataSource {
  List<ProductModel> readAll();
  Future<void> writeAll(List<ProductModel> products);
}

class WishlistLocalDataSourceImpl implements WishlistLocalDataSource {
  WishlistLocalDataSourceImpl(this._prefs);

  final SharedPreferences _prefs;

  static const _kWishlistKey = 'wishlist_products';

  @override
  List<ProductModel> readAll() {
    final raw = _prefs.getString(_kWishlistKey);
    if (raw == null) return const [];
    try {
      final list = jsonDecode(raw) as List<dynamic>;
      return list
          .map((e) => ProductModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (_) {
      // Corrupt cache — start fresh rather than crashing.
      return const [];
    }
  }

  @override
  Future<void> writeAll(List<ProductModel> products) async {
    final encoded = jsonEncode(products.map((p) => p.toJson()).toList());
    await _prefs.setString(_kWishlistKey, encoded);
  }
}

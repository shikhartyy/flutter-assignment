import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/error/exceptions.dart';
import '../models/category_model.dart';
import '../models/products_page_model.dart';

/// Local data source for offline caching. Persists the first page of the
/// default product list and the category list in [SharedPreferences] so the
/// app can render meaningful content with no connectivity.
abstract class ProductLocalDataSource {
  Future<void> cacheFirstPage(ProductsPageModel page);
  Future<ProductsPageModel> getCachedFirstPage();

  Future<void> cacheCategories(List<CategoryModel> categories);
  Future<List<CategoryModel>> getCachedCategories();
}

class ProductLocalDataSourceImpl implements ProductLocalDataSource {
  ProductLocalDataSourceImpl(this._prefs);

  final SharedPreferences _prefs;

  static const _kProductsKey = 'cache_products_first_page';
  static const _kCategoriesKey = 'cache_categories';

  @override
  Future<void> cacheFirstPage(ProductsPageModel page) async {
    await _prefs.setString(_kProductsKey, jsonEncode(page.toJson()));
  }

  @override
  Future<ProductsPageModel> getCachedFirstPage() async {
    final raw = _prefs.getString(_kProductsKey);
    if (raw == null) throw const CacheException();
    try {
      return ProductsPageModel.fromJson(
        jsonDecode(raw) as Map<String, dynamic>,
      );
    } catch (_) {
      throw const CacheException('Cached products are corrupt');
    }
  }

  @override
  Future<void> cacheCategories(List<CategoryModel> categories) async {
    final encoded = jsonEncode(categories.map((c) => c.toJson()).toList());
    await _prefs.setString(_kCategoriesKey, encoded);
  }

  @override
  Future<List<CategoryModel>> getCachedCategories() async {
    final raw = _prefs.getString(_kCategoriesKey);
    if (raw == null) throw const CacheException();
    try {
      final list = jsonDecode(raw) as List<dynamic>;
      return list
          .map((e) => CategoryModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (_) {
      throw const CacheException('Cached categories are corrupt');
    }
  }
}

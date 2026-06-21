import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/providers.dart';
import '../../../../core/utils/result.dart';
import '../../domain/entities/category.dart';
import '../../domain/entities/product.dart';
import 'product_filter.dart';
import 'product_list_notifier.dart';

/// Categories for the filter chips. Auto-disposed [FutureProvider] so it loads
/// once and is shared across screens.
final categoriesProvider = FutureProvider<List<Category>>((ref) async {
  final result = await ref.watch(getCategoriesProvider)();
  return switch (result) {
    Success<List<Category>>(:final value) => value,
    Error<List<Category>>(:final failure) => throw Exception(failure.message),
  };
});

/// Single product detail, keyed by id. Used by the detail screen.
final productDetailProvider =
    FutureProvider.family<Product, int>((ref, id) async {
  final result = await ref.watch(getProductByIdProvider)(id);
  return switch (result) {
    Success<Product>(:final value) => value,
    Error<Product>(:final failure) => throw Exception(failure.message),
  };
});

/// The product list after applying the client-side price filter.
///
/// Server-side filters (search/category) are already baked into the list from
/// the notifier; here we only narrow by the selected price range.
final filteredProductsProvider = Provider<List<Product>>((ref) {
  final items = ref.watch(productListProvider).items;
  final filter = ref.watch(productFilterProvider);

  if (!filter.hasPriceFilter) return items;

  final min = filter.minPrice ?? double.negativeInfinity;
  final max = filter.maxPrice ?? double.infinity;
  return items.where((p) {
    final price = p.discountedPrice;
    return price >= min && price <= max;
  }).toList();
});

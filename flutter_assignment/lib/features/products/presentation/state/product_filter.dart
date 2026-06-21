import 'package:equatable/equatable.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Immutable description of the currently applied filters.
///
/// [searchQuery] and [category] affect the API request (server-side), while
/// [minPrice]/[maxPrice] are applied client-side to the loaded items because
/// dummyjson does not expose price-range query parameters.
class ProductFilter extends Equatable {
  const ProductFilter({
    this.searchQuery = '',
    this.category,
    this.minPrice,
    this.maxPrice,
  });

  final String searchQuery;
  final String? category;
  final double? minPrice;
  final double? maxPrice;

  /// Whether two filters differ in a way that requires a new network request
  /// (i.e. search text or category changed). Price changes are client-side
  /// only and do not need a refetch.
  bool requiresRefetch(ProductFilter other) =>
      searchQuery.trim() != other.searchQuery.trim() ||
      category != other.category;

  bool get hasPriceFilter => minPrice != null || maxPrice != null;

  bool get isActive =>
      searchQuery.trim().isNotEmpty || category != null || hasPriceFilter;

  ProductFilter copyWith({
    String? searchQuery,
    Object? category = _sentinel,
    Object? minPrice = _sentinel,
    Object? maxPrice = _sentinel,
  }) {
    return ProductFilter(
      searchQuery: searchQuery ?? this.searchQuery,
      category: category == _sentinel ? this.category : category as String?,
      minPrice: minPrice == _sentinel ? this.minPrice : minPrice as double?,
      maxPrice: maxPrice == _sentinel ? this.maxPrice : maxPrice as double?,
    );
  }

  static const Object _sentinel = Object();

  @override
  List<Object?> get props => [searchQuery, category, minPrice, maxPrice];
}

/// Holds and mutates the active [ProductFilter].
class ProductFilterNotifier extends StateNotifier<ProductFilter> {
  ProductFilterNotifier() : super(const ProductFilter());

  void setSearch(String query) =>
      state = state.copyWith(searchQuery: query);

  /// Pass `null` to clear the category (the "All" chip).
  void setCategory(String? slug) => state = state.copyWith(category: slug);

  void setPriceRange(double? min, double? max) =>
      state = state.copyWith(minPrice: min, maxPrice: max);

  void clearPriceRange() =>
      state = state.copyWith(minPrice: null, maxPrice: null);

  void clearAll() => state = const ProductFilter();
}

final productFilterProvider =
    StateNotifierProvider<ProductFilterNotifier, ProductFilter>(
  (ref) => ProductFilterNotifier(),
);

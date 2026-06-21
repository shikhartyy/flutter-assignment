import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/providers.dart';
import '../../domain/usecases/get_products.dart';
import 'product_filter.dart';
import 'product_list_state.dart';

/// Drives the paginated product list and reacts to filter changes.
///
/// - The first page is loaded on creation.
/// - When the search text or category changes, the list resets and reloads.
/// - [loadMore] appends the next page for infinite scrolling and stops once
///   the server reports no more items.
class ProductListNotifier extends StateNotifier<ProductListState> {
  ProductListNotifier(this._getProducts, this._ref)
      : super(const ProductListState()) {
    // Reload from scratch whenever the query (search/category) changes.
    _ref.listen<ProductFilter>(productFilterProvider, (previous, next) {
      if (previous == null || previous.requiresRefetch(next)) {
        refresh();
      }
    });
    refresh();
  }

  final GetProducts _getProducts;
  final Ref _ref;

  ProductFilter get _filter => _ref.read(productFilterProvider);

  /// Loads page 0, replacing any existing items.
  Future<void> refresh() async {
    state = const ProductListState(status: ProductListStatus.loading);
    final filter = _filter;

    final result = await _getProducts(
      page: 0,
      search: filter.searchQuery,
      category: filter.category,
    );

    result.fold(
      (failure) => state = state.copyWith(
        status: ProductListStatus.error,
        failure: failure,
      ),
      (pageData) => state = ProductListState(
        status: ProductListStatus.loaded,
        items: pageData.products,
        page: 0,
        hasMore: pageData.products.length < pageData.total &&
            pageData.products.isNotEmpty,
      ),
    );
  }

  /// Loads the next page and appends it. No-op while already loading, when
  /// there are no more items, or before the first page has loaded.
  Future<void> loadMore() async {
    if (state.isLoadingMore ||
        !state.hasMore ||
        state.status != ProductListStatus.loaded) {
      return;
    }

    state = state.copyWith(isLoadingMore: true, loadMoreFailed: false);
    final filter = _filter;
    final nextPage = state.page + 1;

    final result = await _getProducts(
      page: nextPage,
      search: filter.searchQuery,
      category: filter.category,
    );

    result.fold(
      (failure) => state = state.copyWith(
        isLoadingMore: false,
        loadMoreFailed: true,
      ),
      (pageData) {
        final combined = [...state.items, ...pageData.products];
        state = state.copyWith(
          items: combined,
          page: nextPage,
          isLoadingMore: false,
          hasMore: combined.length < pageData.total &&
              pageData.products.isNotEmpty,
        );
      },
    );
  }
}

final productListProvider =
    StateNotifierProvider<ProductListNotifier, ProductListState>(
  (ref) => ProductListNotifier(ref.watch(getProductsProvider), ref),
);

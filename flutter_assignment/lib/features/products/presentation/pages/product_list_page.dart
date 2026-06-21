import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/widgets/app_error_view.dart';
import '../../../wishlist/presentation/state/wishlist_notifier.dart';
import '../../domain/entities/product.dart';
import '../state/product_filter.dart';
import '../state/product_list_notifier.dart';
import '../state/product_list_state.dart';
import '../state/product_providers.dart';
import '../widgets/category_filter_bar.dart';
import '../widgets/price_filter_sheet.dart';
import '../widgets/product_card.dart';
import '../widgets/product_search_bar.dart';

/// Home screen: searchable, filterable, infinitely-scrolling product list.
class ProductListPage extends ConsumerStatefulWidget {
  const ProductListPage({super.key});

  @override
  ConsumerState<ProductListPage> createState() => _ProductListPageState();
}

class _ProductListPageState extends ConsumerState<ProductListPage> {
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    // Trigger loadMore when within 300px of the bottom.
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 300) {
      ref.read(productListProvider.notifier).loadMore();
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(productListProvider);
    final filter = ref.watch(productFilterProvider);
    final visibleProducts = ref.watch(filteredProductsProvider);
    final wishlistCount = ref.watch(wishlistProvider).length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Products'),
        actions: [
          IconButton(
            tooltip: 'Filter by price',
            icon: Icon(
              filter.hasPriceFilter
                  ? Icons.filter_alt
                  : Icons.filter_alt_outlined,
            ),
            onPressed: () => PriceFilterSheet.show(context),
          ),
          _WishlistButton(count: wishlistCount),
        ],
      ),
      body: Column(
        children: [
          const ProductSearchBar(),
          const CategoryFilterBar(),
          if (filter.isActive) _ActiveFiltersRow(filter: filter),
          const Divider(height: 1),
          Expanded(child: _buildBody(state, visibleProducts)),
        ],
      ),
    );
  }

  Widget _buildBody(ProductListState state, List<Product> visibleProducts) {
    switch (state.status) {
      case ProductListStatus.initial:
      case ProductListStatus.loading:
        return const Center(child: CircularProgressIndicator());
      case ProductListStatus.error:
        return AppErrorView(
          message: state.failure?.message ?? 'Failed to load products',
          onRetry: () => ref.read(productListProvider.notifier).refresh(),
        );
      case ProductListStatus.loaded:
        if (visibleProducts.isEmpty) {
          return const AppErrorView(
            icon: Icons.search_off,
            message: 'No products match your filters.',
          );
        }
        return RefreshIndicator(
          onRefresh: () => ref.read(productListProvider.notifier).refresh(),
          child: ListView.builder(
            controller: _scrollController,
            // +1 for the bottom loading / end indicator.
            itemCount: visibleProducts.length + 1,
            itemBuilder: (context, index) {
              if (index >= visibleProducts.length) {
                return _ListFooter(state: state, ref: ref);
              }
              final product = visibleProducts[index];
              return ProductCard(
                product: product,
                onTap: () => context.push('/product/${product.id}'),
              );
            },
          ),
        );
    }
  }
}

class _WishlistButton extends StatelessWidget {
  const _WishlistButton({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        IconButton(
          tooltip: 'Wishlist',
          icon: const Icon(Icons.favorite),
          onPressed: () => context.push('/wishlist'),
        ),
        if (count > 0)
          Positioned(
            right: 6,
            top: 6,
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: const BoxDecoration(
                color: Colors.redAccent,
                shape: BoxShape.circle,
              ),
              constraints: const BoxConstraints(minWidth: 18, minHeight: 18),
              child: Text(
                '$count',
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white, fontSize: 10),
              ),
            ),
          ),
      ],
    );
  }
}

class _ActiveFiltersRow extends ConsumerWidget {
  const _ActiveFiltersRow({required this.filter});

  final ProductFilter filter;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Align(
      alignment: Alignment.centerRight,
      child: TextButton.icon(
        onPressed: () => ref.read(productFilterProvider.notifier).clearAll(),
        icon: const Icon(Icons.clear_all, size: 18),
        label: const Text('Clear filters'),
      ),
    );
  }
}

/// Footer shown at the end of the list: a spinner while loading the next page,
/// a retry button if it failed, or an "end of list" marker.
class _ListFooter extends StatelessWidget {
  const _ListFooter({required this.state, required this.ref});

  final ProductListState state;
  final WidgetRef ref;

  @override
  Widget build(BuildContext context) {
    if (state.isLoadingMore) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 24),
        child: Center(child: CircularProgressIndicator()),
      );
    }
    if (state.loadMoreFailed) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Center(
          child: TextButton.icon(
            onPressed: () => ref.read(productListProvider.notifier).loadMore(),
            icon: const Icon(Icons.refresh),
            label: const Text('Tap to retry'),
          ),
        ),
      );
    }
    if (!state.hasMore) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 24),
        child: Center(
          child: Text(
            'You\'ve reached the end',
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ),
      );
    }
    return const SizedBox(height: 48);
  }
}

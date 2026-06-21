import 'package:equatable/equatable.dart';

import '../../../../core/error/failure.dart';
import '../../domain/entities/product.dart';

/// Status of the initial (page 0) load.
enum ProductListStatus { initial, loading, loaded, error }

/// State for the paginated product list.
///
/// [items] holds every product fetched so far (across pages). The widget layer
/// applies the client-side price filter on top of this list.
class ProductListState extends Equatable {
  const ProductListState({
    this.status = ProductListStatus.initial,
    this.items = const [],
    this.page = 0,
    this.hasMore = true,
    this.isLoadingMore = false,
    this.failure,
    this.loadMoreFailed = false,
  });

  final ProductListStatus status;
  final List<Product> items;
  final int page;
  final bool hasMore;
  final bool isLoadingMore;
  final Failure? failure;
  final bool loadMoreFailed;

  ProductListState copyWith({
    ProductListStatus? status,
    List<Product>? items,
    int? page,
    bool? hasMore,
    bool? isLoadingMore,
    Failure? failure,
    bool clearFailure = false,
    bool? loadMoreFailed,
  }) {
    return ProductListState(
      status: status ?? this.status,
      items: items ?? this.items,
      page: page ?? this.page,
      hasMore: hasMore ?? this.hasMore,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      failure: clearFailure ? null : (failure ?? this.failure),
      loadMoreFailed: loadMoreFailed ?? this.loadMoreFailed,
    );
  }

  @override
  List<Object?> get props =>
      [status, items, page, hasMore, isLoadingMore, failure, loadMoreFailed];
}

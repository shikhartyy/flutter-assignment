import 'package:equatable/equatable.dart';

import 'product.dart';

/// One page of products returned by a paginated request, along with the total
/// number of products available for the current query. [total] lets the
/// notifier know when there are no more pages to load.
class ProductsPage extends Equatable {
  const ProductsPage({required this.products, required this.total});

  final List<Product> products;
  final int total;

  @override
  List<Object?> get props => [products, total];
}

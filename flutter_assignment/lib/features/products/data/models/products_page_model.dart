import '../../domain/entities/products_page.dart';
import 'product_model.dart';

/// Maps the paginated `/products` response envelope:
/// `{ products: [...], total, skip, limit }`.
class ProductsPageModel extends ProductsPage {
  const ProductsPageModel({required super.products, required super.total});

  factory ProductsPageModel.fromJson(Map<String, dynamic> json) {
    final list = (json['products'] as List<dynamic>? ?? const [])
        .map((e) => ProductModel.fromJson(e as Map<String, dynamic>))
        .toList();
    return ProductsPageModel(
      products: list,
      total: (json['total'] as num?)?.toInt() ?? list.length,
    );
  }

  Map<String, dynamic> toJson() => {
        'products': products
            .map((p) => (p as ProductModel).toJson())
            .toList(),
        'total': total,
      };
}

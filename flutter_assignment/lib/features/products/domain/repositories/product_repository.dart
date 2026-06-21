import '../../../../core/utils/result.dart';
import '../entities/category.dart';
import '../entities/product.dart';
import '../entities/products_page.dart';

/// Contract for product data access. The domain layer depends only on this
/// abstraction (Repository Pattern); the concrete implementation lives in the
/// data layer and coordinates remote + local data sources.
abstract class ProductRepository {
  /// Fetches a page of products.
  ///
  /// - [page] is zero-based and converted to a `skip` offset internally.
  /// - [search] (when non-empty) queries by title via the search endpoint.
  /// - [category] (when non-null) restricts results to that category slug.
  ///
  /// When offline, falls back to cached results for the first, unfiltered page.
  Future<Result<ProductsPage>> getProducts({
    required int page,
    String? search,
    String? category,
  });

  /// Fetches the list of available categories (cached for offline use).
  Future<Result<List<Category>>> getCategories();

  /// Fetches a single product by [id].
  Future<Result<Product>> getProductById(int id);
}

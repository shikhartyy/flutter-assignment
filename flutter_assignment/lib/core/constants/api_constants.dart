/// Centralized API endpoint and pagination constants.
class ApiConstants {
  ApiConstants._();

  static const String baseUrl = 'https://dummyjson.com';

  static const String products = '/products';
  static const String productsSearch = '/products/search';
  static const String categories = '/products/categories';

  /// Builds the `/products/category/{slug}` path for a given category slug.
  static String productsByCategory(String slug) => '/products/category/$slug';

  /// Builds the `/products/{id}` path for a single product.
  static String productById(int id) => '/products/$id';

  /// Number of products fetched per pagination page.
  static const int pageSize = 20;
}

import '../../../products/domain/entities/product.dart';

/// Contract for wishlist persistence. Implemented on top of local storage.
abstract class WishlistRepository {
  /// Returns all wishlisted products (most recently added first).
  List<Product> getAll();

  /// Adds [product] to the wishlist (no-op if already present).
  Future<void> add(Product product);

  /// Removes the product with [id] from the wishlist.
  Future<void> remove(int id);

  /// Whether a product with [id] is currently wishlisted.
  bool contains(int id);
}

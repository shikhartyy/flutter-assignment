import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/providers.dart';
import '../../../products/domain/entities/product.dart';
import '../../domain/repositories/wishlist_repository.dart';

/// Exposes the wishlist as reactive state. The UI watches this to keep the
/// heart icons and the wishlist screen in sync.
class WishlistNotifier extends StateNotifier<List<Product>> {
  WishlistNotifier(this._repository) : super(_repository.getAll());

  final WishlistRepository _repository;

  bool isWishlisted(int id) => state.any((p) => p.id == id);

  Future<void> toggle(Product product) async {
    if (isWishlisted(product.id)) {
      await _repository.remove(product.id);
    } else {
      await _repository.add(product);
    }
    state = _repository.getAll();
  }

  Future<void> remove(int id) async {
    await _repository.remove(id);
    state = _repository.getAll();
  }
}

final wishlistProvider =
    StateNotifierProvider<WishlistNotifier, List<Product>>(
  (ref) => WishlistNotifier(ref.watch(wishlistRepositoryProvider)),
);

/// Convenience: whether a specific product id is wishlisted.
final isWishlistedProvider = Provider.family<bool, int>(
  (ref, id) => ref.watch(wishlistProvider).any((p) => p.id == id),
);

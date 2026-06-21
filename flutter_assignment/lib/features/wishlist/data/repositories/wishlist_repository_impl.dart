import '../../../products/data/models/product_model.dart';
import '../../../products/domain/entities/product.dart';
import '../../domain/repositories/wishlist_repository.dart';
import '../datasources/wishlist_local_data_source.dart';

/// [WishlistRepository] backed by [WishlistLocalDataSource]. Keeps an in-memory
/// list mirrored to local storage on every mutation.
class WishlistRepositoryImpl implements WishlistRepository {
  WishlistRepositoryImpl(this._local) {
    _items = List<ProductModel>.from(_local.readAll());
  }

  final WishlistLocalDataSource _local;
  late List<ProductModel> _items;

  @override
  List<Product> getAll() => List.unmodifiable(_items);

  @override
  bool contains(int id) => _items.any((p) => p.id == id);

  @override
  Future<void> add(Product product) async {
    if (contains(product.id)) return;
    // Newest first.
    _items = [ProductModel.fromEntity(product), ..._items];
    await _local.writeAll(_items);
  }

  @override
  Future<void> remove(int id) async {
    _items = _items.where((p) => p.id != id).toList();
    await _local.writeAll(_items);
  }
}

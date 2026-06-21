import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../features/products/data/datasources/product_local_data_source.dart';
import '../../features/products/data/datasources/product_remote_data_source.dart';
import '../../features/products/data/repositories/product_repository_impl.dart';
import '../../features/products/domain/repositories/product_repository.dart';
import '../../features/products/domain/usecases/get_categories.dart';
import '../../features/products/domain/usecases/get_product_by_id.dart';
import '../../features/products/domain/usecases/get_products.dart';
import '../../features/wishlist/data/datasources/wishlist_local_data_source.dart';
import '../../features/wishlist/data/repositories/wishlist_repository_impl.dart';
import '../../features/wishlist/domain/repositories/wishlist_repository.dart';
import '../network/dio_client.dart';
import '../network/network_info.dart';

/// Composition root. All cross-layer wiring lives here as Riverpod providers,
/// so widgets depend on abstractions and dependencies are easy to override in
/// tests.

/// Provides the [SharedPreferences] instance. Overridden in `main()` with the
/// already-initialized instance so the rest of the graph stays synchronous.
final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError(
    'sharedPreferencesProvider must be overridden in main()',
  );
});

final dioProvider = Provider<Dio>((ref) => DioClient.create());

final connectivityProvider = Provider<Connectivity>((ref) => Connectivity());

final networkInfoProvider = Provider<NetworkInfo>(
  (ref) => NetworkInfoImpl(ref.watch(connectivityProvider)),
);

// ---------------------------------------------------------------------------
// Products feature wiring
// ---------------------------------------------------------------------------

final productRemoteDataSourceProvider = Provider<ProductRemoteDataSource>(
  (ref) => ProductRemoteDataSourceImpl(ref.watch(dioProvider)),
);

final productLocalDataSourceProvider = Provider<ProductLocalDataSource>(
  (ref) => ProductLocalDataSourceImpl(ref.watch(sharedPreferencesProvider)),
);

final productRepositoryProvider = Provider<ProductRepository>(
  (ref) => ProductRepositoryImpl(
    remote: ref.watch(productRemoteDataSourceProvider),
    local: ref.watch(productLocalDataSourceProvider),
    networkInfo: ref.watch(networkInfoProvider),
  ),
);

final getProductsProvider = Provider<GetProducts>(
  (ref) => GetProducts(ref.watch(productRepositoryProvider)),
);

final getCategoriesProvider = Provider<GetCategories>(
  (ref) => GetCategories(ref.watch(productRepositoryProvider)),
);

final getProductByIdProvider = Provider<GetProductById>(
  (ref) => GetProductById(ref.watch(productRepositoryProvider)),
);

// ---------------------------------------------------------------------------
// Wishlist feature wiring
// ---------------------------------------------------------------------------

final wishlistLocalDataSourceProvider = Provider<WishlistLocalDataSource>(
  (ref) => WishlistLocalDataSourceImpl(ref.watch(sharedPreferencesProvider)),
);

final wishlistRepositoryProvider = Provider<WishlistRepository>(
  (ref) => WishlistRepositoryImpl(ref.watch(wishlistLocalDataSourceProvider)),
);

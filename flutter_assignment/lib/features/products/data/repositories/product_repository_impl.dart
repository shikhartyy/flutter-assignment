import '../../../../core/constants/api_constants.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/network/network_info.dart';
import '../../../../core/utils/result.dart';
import '../../domain/entities/category.dart';
import '../../domain/entities/product.dart';
import '../../domain/entities/products_page.dart';
import '../../domain/repositories/product_repository.dart';
import '../datasources/product_local_data_source.dart';
import '../datasources/product_remote_data_source.dart';

/// Concrete [ProductRepository] coordinating the remote API and the local
/// cache. It converts low-level exceptions into domain [Failure]s and applies
/// the offline-first fallback for the default product feed.
class ProductRepositoryImpl implements ProductRepository {
  ProductRepositoryImpl({
    required this.remote,
    required this.local,
    required this.networkInfo,
  });

  final ProductRemoteDataSource remote;
  final ProductLocalDataSource local;
  final NetworkInfo networkInfo;

  bool _isDefaultFirstPage(int page, String? search, String? category) =>
      page == 0 &&
      (search == null || search.trim().isEmpty) &&
      (category == null || category.isEmpty);

  @override
  Future<Result<ProductsPage>> getProducts({
    required int page,
    String? search,
    String? category,
  }) async {
    final isDefaultFirstPage = _isDefaultFirstPage(page, search, category);

    // Offline: serve the cached first page when possible, otherwise fail.
    if (!await networkInfo.isConnected) {
      if (isDefaultFirstPage) {
        try {
          final cached = await local.getCachedFirstPage();
          return Success(cached);
        } on CacheException catch (e) {
          return Error(NetworkFailure(e.message));
        }
      }
      return const Error(NetworkFailure());
    }

    try {
      final pageData = await remote.getProducts(
        skip: page * ApiConstants.pageSize,
        limit: ApiConstants.pageSize,
        search: search,
        category: category,
      );

      // Refresh the offline cache opportunistically on the default first page.
      if (isDefaultFirstPage) {
        await local.cacheFirstPage(pageData);
      }
      return Success(pageData);
    } on ServerException catch (e) {
      // Last-resort fallback to cache for the default first page.
      if (isDefaultFirstPage) {
        try {
          final cached = await local.getCachedFirstPage();
          return Success(cached);
        } on CacheException catch (_) {
          // Ignore and surface the original server failure below.
        }
      }
      return Error(ServerFailure(e.message));
    }
  }

  @override
  Future<Result<List<Category>>> getCategories() async {
    if (!await networkInfo.isConnected) {
      try {
        return Success(await local.getCachedCategories());
      } on CacheException catch (e) {
        return Error(NetworkFailure(e.message));
      }
    }

    try {
      final categories = await remote.getCategories();
      await local.cacheCategories(categories);
      return Success(categories);
    } on ServerException catch (e) {
      try {
        return Success(await local.getCachedCategories());
      } on CacheException catch (_) {
        return Error(ServerFailure(e.message));
      }
    }
  }

  @override
  Future<Result<Product>> getProductById(int id) async {
    if (!await networkInfo.isConnected) {
      return const Error(NetworkFailure());
    }
    try {
      return Success(await remote.getProductById(id));
    } on ServerException catch (e) {
      return Error(ServerFailure(e.message));
    }
  }
}

import 'package:dio/dio.dart';

import '../../../../core/constants/api_constants.dart';
import '../../../../core/error/exceptions.dart';
import '../models/category_model.dart';
import '../models/product_model.dart';
import '../models/products_page_model.dart';

/// Remote data source: the only place that talks HTTP to dummyjson.
abstract class ProductRemoteDataSource {
  Future<ProductsPageModel> getProducts({
    required int skip,
    required int limit,
    String? search,
    String? category,
  });

  Future<List<CategoryModel>> getCategories();

  Future<ProductModel> getProductById(int id);
}

class ProductRemoteDataSourceImpl implements ProductRemoteDataSource {
  ProductRemoteDataSourceImpl(this._dio);

  final Dio _dio;

  @override
  Future<ProductsPageModel> getProducts({
    required int skip,
    required int limit,
    String? search,
    String? category,
  }) async {
    try {
      // Endpoint selection: search takes priority, then category, then the
      // default product list. All three support skip/limit pagination.
      final String path;
      final Map<String, dynamic> query = {'limit': limit, 'skip': skip};

      if (search != null && search.trim().isNotEmpty) {
        path = ApiConstants.productsSearch;
        query['q'] = search.trim();
      } else if (category != null && category.isNotEmpty) {
        path = ApiConstants.productsByCategory(category);
      } else {
        path = ApiConstants.products;
      }

      final response = await _dio.get<Map<String, dynamic>>(
        path,
        queryParameters: query,
      );
      return ProductsPageModel.fromJson(response.data ?? const {});
    } on DioException catch (e) {
      throw ServerException(_messageFromDio(e));
    }
  }

  @override
  Future<List<CategoryModel>> getCategories() async {
    try {
      final response =
          await _dio.get<List<dynamic>>(ApiConstants.categories);
      return (response.data ?? const [])
          .map((e) => CategoryModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      throw ServerException(_messageFromDio(e));
    }
  }

  @override
  Future<ProductModel> getProductById(int id) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        ApiConstants.productById(id),
      );
      return ProductModel.fromJson(response.data ?? const {});
    } on DioException catch (e) {
      throw ServerException(_messageFromDio(e));
    }
  }

  String _messageFromDio(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return 'Connection timed out. Please try again.';
      case DioExceptionType.badResponse:
        return 'Server responded with ${e.response?.statusCode}.';
      case DioExceptionType.cancel:
        return 'Request was cancelled.';
      case DioExceptionType.connectionError:
        return 'Could not connect to the server.';
      default:
        return e.message ?? 'Unexpected network error.';
    }
  }
}

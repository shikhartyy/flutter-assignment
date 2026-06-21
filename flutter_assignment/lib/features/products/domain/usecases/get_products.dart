import '../../../../core/constants/api_constants.dart';
import '../../../../core/utils/result.dart';
import '../entities/products_page.dart';
import '../repositories/product_repository.dart';

/// Use case: fetch a paginated, optionally filtered page of products.
class GetProducts {
  const GetProducts(this._repository);

  final ProductRepository _repository;

  Future<Result<ProductsPage>> call({
    required int page,
    String? search,
    String? category,
  }) {
    assert(page >= 0, 'page must be zero-based');
    return _repository.getProducts(
      page: page,
      search: search,
      category: category,
    );
  }

  /// Page size used by the pagination logic.
  int get pageSize => ApiConstants.pageSize;
}

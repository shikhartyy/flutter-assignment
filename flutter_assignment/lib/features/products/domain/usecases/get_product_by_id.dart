import '../../../../core/utils/result.dart';
import '../entities/product.dart';
import '../repositories/product_repository.dart';

/// Use case: fetch a single product by its id (for the detail screen).
class GetProductById {
  const GetProductById(this._repository);

  final ProductRepository _repository;

  Future<Result<Product>> call(int id) => _repository.getProductById(id);
}

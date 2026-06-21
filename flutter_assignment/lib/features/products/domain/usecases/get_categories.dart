import '../../../../core/utils/result.dart';
import '../entities/category.dart';
import '../repositories/product_repository.dart';

/// Use case: fetch the list of product categories.
class GetCategories {
  const GetCategories(this._repository);

  final ProductRepository _repository;

  Future<Result<List<Category>>> call() => _repository.getCategories();
}

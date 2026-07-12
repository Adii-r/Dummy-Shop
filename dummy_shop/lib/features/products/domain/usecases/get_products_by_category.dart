import '../entities/product_entity.dart';
import '../repositories/product_repository.dart';

class GetProductsByCategory {
  final ProductRepository repository;

  GetProductsByCategory(this.repository);

  Future<List<ProductEntity>> call(
      String category,
      ) {
    return repository.getProductsByCategory(category);
  }
}
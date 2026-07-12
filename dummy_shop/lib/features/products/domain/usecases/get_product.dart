import '../entities/product_entity.dart';
import '../repositories/product_repository.dart';

class GetProduct {
  final ProductRepository repository;

  GetProduct(this.repository);

  Future<ProductEntity> call(int id) {
    return repository.getProduct(id);
  }
}
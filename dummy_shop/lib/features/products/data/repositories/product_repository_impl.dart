import '../../domain/entities/product_entity.dart';
import '../../domain/repositories/product_repository.dart';
import '../datasources/product_datasource.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductDataSource dataSource;

  ProductRepositoryImpl(this.dataSource);

  @override
  Future<List<ProductEntity>> getProducts() {
    return dataSource.getProducts();
  }

  @override
  Future<ProductEntity> getProduct(int id) {
    return dataSource.getProduct(id);
  }

  @override
  Future<List<String>> getCategories() {
    return dataSource.getCategories();
  }

  @override
  Future<List<ProductEntity>> searchProducts(String query) {
    return dataSource.searchProducts(query);
  }

  @override
  Future<List<ProductEntity>> getProductsByCategory(
      String category,
      ) {
    return dataSource.getProductsByCategory(category);
  }
}
import '../entities/product_entity.dart';

abstract class ProductRepository {

  Future<List<ProductEntity>> getProducts();
  Future<ProductEntity> getProduct(int id);
  Future<List<String>> getCategories();
  Future<List<ProductEntity>> searchProducts(String query);
  Future<List<ProductEntity>> getProductsByCategory(String category);
}
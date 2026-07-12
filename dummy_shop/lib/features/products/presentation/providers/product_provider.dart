import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

import '../../../../core/network/dio_client.dart';
import '../../../../core/providers/core_provider.dart';
import '../../data/datasources/product_datasource.dart';
import '../../data/repositories/product_repository_impl.dart';
import '../../domain/entities/product_entity.dart';
import '../../domain/repositories/product_repository.dart';
import '../../domain/usecases/get_categories.dart';
import '../../domain/usecases/get_product.dart';
import '../../domain/usecases/get_products.dart';
import '../../domain/usecases/get_products_by_category.dart';
import '../../domain/usecases/search_products.dart';

final productDatasourceProvider =
Provider<ProductDataSource>((ref) {
  return ProductDataSource(
    ref.read(dioProvider),
  );
});

final productRepositoryProvider =
Provider<ProductRepository>((ref) {
  return ProductRepositoryImpl(
    ref.read(productDatasourceProvider),
  );
});

final getProductsProvider =
Provider<GetProducts>((ref) {
  return GetProducts(
    ref.read(productRepositoryProvider),
  );
});

final getProductProvider =
Provider<GetProduct>((ref) {
  return GetProduct(
    ref.read(productRepositoryProvider),
  );
});

final getCategoriesProvider =
Provider<GetCategories>((ref) {
  return GetCategories(
    ref.read(productRepositoryProvider),
  );
});

final searchProductsProvider =
Provider<SearchProducts>((ref) {
  return SearchProducts(
    ref.read(productRepositoryProvider),
  );
});

final getProductsByCategoryProvider =
Provider<GetProductsByCategory>((ref) {
  return GetProductsByCategory(
    ref.read(productRepositoryProvider),
  );
});

final productsProvider =
FutureProvider<List<ProductEntity>>((ref) async {
  return ref.read(getProductsProvider)();
});

final categoriesProvider =
FutureProvider<List<String>>((ref) async {
  return ref.read(getCategoriesProvider)();
});

final selectedCategoryProvider =
StateProvider<String>((ref) => "All");
import 'package:dio/dio.dart';
import '../models/product_model.dart';

class ProductDataSource {

  final Dio dio;
  ProductDataSource(this.dio);

  Future<List<ProductModel>> getProducts() async {
    final response = await dio.get("/products");
    return (response.data["products"] as List)
        .map((e) => ProductModel.fromJson(e))
        .toList();
  }

  Future<ProductModel> getProduct(int id) async {
    final response = await dio.get("/products/$id");
    return ProductModel.fromJson(response.data);
  }

  Future<List<String>> getCategories() async {
    final response = await dio.get("/products/category-list");
    return List<String>.from(response.data);
  }

  Future<List<ProductModel>> searchProducts(String query) async {

    final response =
    await dio.get("/products/search?q=$query");
    return (response.data["products"] as List)
        .map((e) => ProductModel.fromJson(e))
        .toList();
  }

  Future<List<ProductModel>> getProductsByCategory(
      String category) async {

    final response =
    await dio.get("/products/category/$category");
    return (response.data["products"] as List)
        .map((e) => ProductModel.fromJson(e))
        .toList();
  }
}
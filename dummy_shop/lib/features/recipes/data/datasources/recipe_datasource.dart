import 'package:dio/dio.dart';

import '../models/recipe_model.dart';

class RecipeDataSource {
  final Dio dio;

  RecipeDataSource(this.dio);

  Future<List<RecipeModel>> getRecipes() async {
    final response = await dio.get("/recipes");

    return (response.data["recipes"] as List)
        .map((e) => RecipeModel.fromJson(e))
        .toList();
  }

  Future<List<RecipeModel>> searchRecipes(
      String query,
      ) async {
    final response = await dio.get(
      "/recipes/search",
      queryParameters: {
        "q": query,
      },
    );

    return (response.data["recipes"] as List)
        .map((e) => RecipeModel.fromJson(e))
        .toList();
  }

  Future<List<String>> getRecipeTags() async {
    final response = await dio.get(
      "/recipes/tags",
    );

    return List<String>.from(response.data);
  }

  Future<List<RecipeModel>> getRecipesByTag(
      String tag,
      ) async {
    final response = await dio.get(
      "/recipes/tag/$tag",
    );

    return (response.data["recipes"] as List)
        .map((e) => RecipeModel.fromJson(e))
        .toList();
  }
}
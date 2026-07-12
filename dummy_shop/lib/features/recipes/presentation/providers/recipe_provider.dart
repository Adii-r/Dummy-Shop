import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/dio_client.dart';
import '../../data/datasources/recipe_datasource.dart';
import '../../data/repositories/receipe_repository_impl.dart';
import '../../domain/repositories/recipe_repository.dart';
import '../../domain/usecases/get_recipes.dart';
import '../../domain/usecases/search_recipes.dart';
import '../../domain/usecases/get_recipe_tags.dart';
import '../../domain/usecases/get_recipes_by_tag.dart';

final recipeDatasourceProvider =
Provider<RecipeDataSource>((ref) {
  return RecipeDataSource(
    DioClient().dio,
  );
});

final recipeRepositoryProvider =
Provider<RecipeRepository>((ref) {
  return RecipeRepositoryImpl(
    ref.read(recipeDatasourceProvider),
  );
});

final getRecipesProvider =
Provider<GetRecipes>((ref) {
  return GetRecipes(
    ref.read(recipeRepositoryProvider),
  );
});

final searchRecipesProvider =
Provider<SearchRecipes>((ref) {
  return SearchRecipes(
    ref.read(recipeRepositoryProvider),
  );
});

final getRecipeTagsProvider =
Provider<GetRecipeTags>((ref) {
  return GetRecipeTags(
    ref.read(recipeRepositoryProvider),
  );
});

final getRecipesByTagProvider =
Provider<GetRecipesByTag>((ref) {
  return GetRecipesByTag(
    ref.read(recipeRepositoryProvider),
  );
});
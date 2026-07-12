import '../../domain/entities/recipe_entity.dart';
import '../../domain/repositories/recipe_repository.dart';
import '../datasources/recipe_datasource.dart';

class RecipeRepositoryImpl implements RecipeRepository {
  final RecipeDataSource datasource;

  RecipeRepositoryImpl(this.datasource);

  @override
  Future<List<RecipeEntity>> getRecipes() {
    return datasource.getRecipes();
  }

  @override
  Future<List<RecipeEntity>> searchRecipes(
      String query,
      ) {
    return datasource.searchRecipes(query);
  }

  @override
  Future<List<String>> getRecipeTags() {
    return datasource.getRecipeTags();
  }

  @override
  Future<List<RecipeEntity>> getRecipesByTag(
      String tag,
      ) {
    return datasource.getRecipesByTag(tag);
  }
}
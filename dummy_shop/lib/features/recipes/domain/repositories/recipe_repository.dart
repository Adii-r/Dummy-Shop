import '../entities/recipe_entity.dart';

abstract class RecipeRepository {
  Future<List<RecipeEntity>> getRecipes();

  Future<List<RecipeEntity>> searchRecipes(
      String query,
      );

  Future<List<String>> getRecipeTags();

  Future<List<RecipeEntity>> getRecipesByTag(
      String tag,
      );
}
import '../entities/recipe_entity.dart';
import '../repositories/recipe_repository.dart';

class SearchRecipes {
  final RecipeRepository repository;

  SearchRecipes(this.repository);

  Future<List<RecipeEntity>> call(
      String query,
      ) {
    return repository.searchRecipes(query);
  }
}
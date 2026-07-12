import '../entities/recipe_entity.dart';
import '../repositories/recipe_repository.dart';

class GetRecipesByTag {
  final RecipeRepository repository;

  GetRecipesByTag(this.repository);

  Future<List<RecipeEntity>> call(
      String tag,
      ) {
    return repository.getRecipesByTag(tag);
  }
}
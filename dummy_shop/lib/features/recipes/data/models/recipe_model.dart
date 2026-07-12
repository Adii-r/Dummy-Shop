import '../../domain/entities/recipe_entity.dart';

class RecipeModel extends RecipeEntity {
  const RecipeModel({
    required super.id,
    required super.name,
    required super.image,
    required super.rating,
    required super.difficulty,
    required super.prepTimeMinutes,
    required super.ingredients,
    required super.instructions,
    required super.cuisine,
    required super.tags,
  });

  factory RecipeModel.fromJson(
      Map<String, dynamic> json,
      ) {
    return RecipeModel(
      id: json["id"],
      name: json["name"],
      image: json["image"],
      rating: (json["rating"] as num).toDouble(),
      difficulty: json["difficulty"],
      prepTimeMinutes: json["prepTimeMinutes"],
      ingredients:
      List<String>.from(json["ingredients"]),
      instructions:
      List<String>.from(json["instructions"]),
      cuisine: json["cuisine"],
      tags: List<String>.from(json["tags"]),
    );
  }
}
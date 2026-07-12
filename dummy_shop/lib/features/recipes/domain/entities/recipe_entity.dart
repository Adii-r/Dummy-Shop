class RecipeEntity {
  final int id;
  final String name;
  final String image;
  final double rating;
  final String difficulty;
  final int prepTimeMinutes;
  final List<String> ingredients;
  final List<String> instructions;
  final String cuisine;
  final List<String> tags;

  const RecipeEntity({
    required this.id,
    required this.name,
    required this.image,
    required this.rating,
    required this.difficulty,
    required this.prepTimeMinutes,
    required this.ingredients,
    required this.instructions,
    required this.cuisine,
    required this.tags,
  });
}
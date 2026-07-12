import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_theme.dart';
import '../../domain/entities/recipe_entity.dart';
import '../widgets/ingredient_tile.dart';
import '../widgets/recipe_rating.dart';

class RecipeDetailScreen
    extends StatelessWidget {

  final RecipeEntity recipe;

  const RecipeDetailScreen({
    super.key,
    required this.recipe,
  });

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: AppTheme.background,

      appBar: AppBar(
        title: const Text("Recipe"),
        centerTitle: true,
        leading: IconButton(
          onPressed: () =>
              context.pop(),
          icon: const Icon(
              Icons.arrow_back),
        ),
      ),

      body: SingleChildScrollView(

        child: Column(

          crossAxisAlignment:
          CrossAxisAlignment.start,

          children: [

            Hero(
              tag: recipe.id,
              child: Image.network(
                recipe.image,
                width: double.infinity,
                height: 260,
                fit: BoxFit.cover,
              ),
            ),

            Padding(
              padding:
              const EdgeInsets.all(20),

              child: Column(

                crossAxisAlignment:
                CrossAxisAlignment.start,

                children: [

                  Text(
                    recipe.name,
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight:
                      FontWeight.bold,
                      fontFamily:
                      AppTheme.headingFont,
                    ),
                  ),

                  const SizedBox(height: 15),

                  RecipeRating(
                    rating: recipe.rating,
                  ),

                  const SizedBox(height: 30),

                  Text(
                    "Ingredients",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight:
                      FontWeight.bold,
                      fontFamily:
                      AppTheme.primaryFont,
                    ),
                  ),

                  const SizedBox(height: 15),

                  ...recipe.ingredients
                      .map(
                        (ingredient) =>
                        IngredientTile(
                          ingredient:
                          ingredient,
                        ),
                  ),

                  const SizedBox(height: 30),

                  Text(
                    "Instructions",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight:
                      FontWeight.bold,
                      fontFamily:
                      AppTheme.primaryFont,
                    ),
                  ),

                  const SizedBox(height: 15),

                  ...List.generate(
                    recipe.instructions
                        .length,
                        (index) {

                      return Padding(

                        padding:
                        const EdgeInsets.only(
                            bottom: 15),

                        child: Row(

                          crossAxisAlignment:
                          CrossAxisAlignment.start,

                          children: [

                            Text(
                              "${index + 1}. ",
                              style:
                              const TextStyle(
                                fontWeight:
                                FontWeight
                                    .bold,
                              ),
                            ),

                            Expanded(
                              child: Text(
                                recipe.instructions[
                                index],
                              ),
                            )
                          ],
                        ),
                      );
                    },
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
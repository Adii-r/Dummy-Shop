import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../domain/entities/recipe_entity.dart';
import '../providers/recipe_provider.dart';

class RecipeSearch extends SearchDelegate {

  final WidgetRef ref;

  RecipeSearch(this.ref);

  @override
  List<Widget>? buildActions(
      BuildContext context) {
    return [
      IconButton(
        onPressed: () {
          query = "";
        },
        icon: const Icon(Icons.clear),
      ),
    ];
  }

  @override
  Widget? buildLeading(
      BuildContext context) {
    return IconButton(
      onPressed: () {
        close(context, null);
      },
      icon: const Icon(Icons.arrow_back),
    );
  }

  @override
  Widget buildResults(
      BuildContext context) {

    return FutureBuilder<List<RecipeEntity>>(

      future: ref
          .read(searchRecipesProvider)(query),

      builder: (context, snapshot) {

        if (!snapshot.hasData) {
          return const Center(
            child:
            CircularProgressIndicator(),
          );
        }

        final recipes =
        snapshot.data!;

        return ListView.builder(
          itemCount: recipes.length,
          itemBuilder: (context, index) {

            final recipe =
            recipes[index];

            return ListTile(

              leading: Image.network(
                recipe.image,
                width: 55,
                fit: BoxFit.cover,
              ),

              title: Text(recipe.name),

              subtitle: Text(
                  "${recipe.prepTimeMinutes} mins"),

              onTap: () {

                close(context, null);

                context.push(
                  "/recipe-detail",
                  extra: recipe,
                );
              },
            );
          },
        );
      },
    );
  }

  @override
  Widget buildSuggestions(
      BuildContext context) {
    return buildResults(context);
  }
}
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_theme.dart';
import '../providers/recipe_provider.dart';
import '../widgets/recipe_card.dart';
import '../widgets/recipe_category_chip.dart';
import 'recipe_search.dart';

class RecipeScreen extends ConsumerStatefulWidget {
  const RecipeScreen({super.key});

  @override
  ConsumerState<RecipeScreen> createState() => _RecipeScreenState();
}

class _RecipeScreenState extends ConsumerState<RecipeScreen> {
  String? selectedTag;

  Future<List> _loadRecipes() async {
    if (selectedTag == null) {
      return await ref.read(getRecipesProvider)();
    }

    return await ref.read(getRecipesByTagProvider)(selectedTag!);
  }

  @override
  Widget build(BuildContext context) {
    final getTags = ref.read(getRecipeTagsProvider);

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: AppTheme.background,
        title: const Text("Recipes"),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              showSearch(
                context: context,
                delegate: RecipeSearch(ref),
              );
            },
          ),
        ],
      ),
      body: FutureBuilder(
        future: Future.wait([
          _loadRecipes(),
          getTags(),
        ]),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          final recipes = snapshot.data![0] as List;
          final tags = snapshot.data![1] as List<String>;

          return Column(
            children: [
              SizedBox(
                height: 50,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: tags.length + 1,
                  itemBuilder: (context, index) {
                    if (index == 0) {
                      return RecipeCategoryChip(
                        title: "All",
                        selected: selectedTag == null,
                        onTap: () {
                          setState(() {
                            selectedTag = null;
                          });
                        },
                      );
                    }

                    final tag = tags[index - 1];

                    return RecipeCategoryChip(
                      title: tag,
                      selected: selectedTag == tag,
                      onTap: () {
                        setState(() {
                          if (selectedTag == tag) {
                            selectedTag = null;
                          } else {
                            selectedTag = tag;
                          }
                        });
                      },
                    );
                  },
                ),
              ),

              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: recipes.length,
                  itemBuilder: (context, index) {
                    return RecipeCard(
                      recipe: recipes[index],
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
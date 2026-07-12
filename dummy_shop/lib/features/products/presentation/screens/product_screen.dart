import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_theme.dart';
import '../../domain/entities/product_entity.dart';
import '../providers/product_provider.dart';
import '../widgets/category_chip.dart';
import '../widgets/product_card.dart';
import 'product_search.dart';

class ProductScreen extends ConsumerWidget {
  const ProductScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final products = ref.watch(productsProvider);
    final categories = ref.watch(categoriesProvider);
    final selectedCategory = ref.watch(selectedCategoryProvider);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppTheme.background,
        elevation: 0,
        centerTitle: false,
        title: Text(
          "Products",
          style: TextStyle(
            fontFamily: AppTheme.headingFont,
            fontSize: 34,
            fontWeight: FontWeight.bold,
            color: AppTheme.textPrimary,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              showSearch(
                context: context,
                delegate: ProductSearch(ref),
              );
            },
            icon: Icon(
              Icons.search,
              color: AppTheme.textPrimary,
            ),
          ),
        ],
      ),

      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(productsProvider);
        },
        child: Column(
          children: [

            SizedBox(
              height: 55,
              child: categories.when(
                data: (items) {
                  final allCategories = ["All", ...items];

                  return ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding:
                    const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: allCategories.length,
                    itemBuilder: (context, index) {
                      final category = allCategories[index];

                      return CategoryChip(
                        title: category,
                        isSelected:
                        selectedCategory == category,
                        onTap: () {
                          ref
                              .read(selectedCategoryProvider
                              .notifier)
                              .state = category;
                        },
                      );
                    },
                  );
                },
                loading: () => const Center(
                  child: CircularProgressIndicator(),
                ),
                error: (_, __) =>
                const SizedBox.shrink(),
              ),
            ),

            Expanded(
              child: products.when(
                data: (list) {

                  List<ProductEntity> filteredProducts;

                  if (selectedCategory == "All") {
                    filteredProducts = list;
                  } else {
                    filteredProducts = list
                        .where(
                          (product) =>
                      product.category ==
                          selectedCategory,
                    )
                        .toList();
                  }

                  return GridView.builder(
                    padding: const EdgeInsets.all(16),

                    gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 15,
                      mainAxisSpacing: 15,
                      childAspectRatio: 0.65,
                    ),

                    itemCount: filteredProducts.length,

                    itemBuilder: (context, index) {
                      final product =
                      filteredProducts[index];

                      return ProductCard(
                        product: product,
                        onTap: () {
                          context.push(
                            "/product-detail",
                            extra: product,
                          );
                        },
                      );
                    },
                  );
                },

                loading: () => Center(
                  child: CircularProgressIndicator(),
                ),

                error: (error, _) => Center(
                  child: Text(error.toString()),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
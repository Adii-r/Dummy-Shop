import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_theme.dart';
import '../../domain/entities/product_entity.dart';
import '../providers/product_provider.dart';

class ProductSearch extends SearchDelegate {

  final WidgetRef ref;

  ProductSearch(this.ref);

  @override
  String get searchFieldLabel => "Search products";

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      if (query.isNotEmpty)
        IconButton(
          onPressed: () {
            query = "";
          },
          icon: const Icon(Icons.clear),
        ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      onPressed: () => close(context, null),
      icon: const Icon(Icons.arrow_back),
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    return _buildSearchResults(context);
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    if (query.isEmpty) {
      return const Center(
        child: Text("Search for products"),
      );
    }

    return _buildSearchResults(context);
  }

  Widget _buildSearchResults(BuildContext context) {

    final future =
    ref.read(searchProductsProvider)(query);

    return FutureBuilder<List<ProductEntity>>(
      future: future,

      builder: (context, snapshot) {

        if (snapshot.connectionState ==
            ConnectionState.waiting) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        if (snapshot.hasError) {
          return Center(
            child: Text(snapshot.error.toString()),
          );
        }

        final products = snapshot.data ?? [];

        if (products.isEmpty) {
          return const Center(
            child: Text("No products found"),
          );
        }

        return ListView.separated(

          itemCount: products.length,

          separatorBuilder: (_, __) =>
          const Divider(height: 1),

          itemBuilder: (context, index) {

            final product = products[index];

            return ListTile(

              leading: ClipRRect(
                borderRadius:
                BorderRadius.circular(10),

                child: CachedNetworkImage(
                  imageUrl: product.thumbnail,
                  width: 55,
                  height: 55,
                  fit: BoxFit.cover,
                ),
              ),

              title: Text(
                product.title,
                style: TextStyle(
                  fontFamily: AppTheme.primaryFont,
                  fontWeight: FontWeight.w600,
                ),
              ),

              trailing: Text(
                "\$${product.price}",
                style: TextStyle(
                  color: AppTheme.primary,
                  fontFamily: AppTheme.primaryFont,
                  fontWeight: FontWeight.bold,
                ),
              ),

              onTap: () {
                close(context, null);

                context.push(
                  "/product-detail",
                  extra: product,
                );
              },
            );
          },
        );
      },
    );
  }
}
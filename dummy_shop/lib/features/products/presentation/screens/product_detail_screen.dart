import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../cart/domain/entities/cart_entity.dart';
import '../../../cart/presentation/providers/cart_provider.dart';
import '../../domain/entities/product_entity.dart';
import '../widgets/image_carousel.dart';
import '../widgets/rating.dart';

class ProductDetailScreen extends ConsumerWidget {
  final ProductEntity product;

  const ProductDetailScreen({
    super.key,
    required this.product,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: AppTheme.background,

      appBar: AppBar(
        backgroundColor: AppTheme.background,
        centerTitle: true,
        title: Text(
          "Detail",
          style: TextStyle(
            fontFamily: AppTheme.primaryFont,
            fontWeight: FontWeight.w600,
          ),
        ),
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: const Icon(Icons.arrow_back),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Hero(
              tag: product.id,
              child: ImageCarousel(
                images: product.images,
              ),
            ),

            const SizedBox(height: 25),

            Text(
              product.title,
              style: TextStyle(
                fontFamily: AppTheme.headingFont,
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            Row(
              children: [

                Text(
                  "\$${product.price}",
                  style: TextStyle(
                    color: AppTheme.primary,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    fontFamily: AppTheme.primaryFont,
                  ),
                ),

                const Spacer(),

                Rating(
                  rating: product.rating,
                ),
              ],
            ),

            const SizedBox(height: 25),

            Text(
              "Description",
              style: TextStyle(
                fontFamily: AppTheme.primaryFont,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              product.description,
              style: TextStyle(
                fontFamily: AppTheme.primaryFont,
                color: AppTheme.textSecondary,
                height: 1.6,
              ),
            ),

            const SizedBox(height: 40),

            PrimaryButton(
              text: "Add to Cart",
              onPressed: () {
                ref.read(cartProvider.notifier)
                    .addToCart(
                  CartItemEntity(
                    id: product.id,
                    title: product.title,
                    thumbnail: product.thumbnail,
                    price: product.price,
                    quantity: 1,
                  ),
                );
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Added to cart"),
                  ),
                );
              },
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
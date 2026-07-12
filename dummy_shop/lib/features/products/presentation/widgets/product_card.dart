import 'package:flutter/material.dart';

import '../../../../core/theme/app_theme.dart';
import '../../domain/entities/product_entity.dart';
import 'rating.dart';

class ProductCard extends StatelessWidget {
  final ProductEntity product;
  final VoidCallback onTap;

  const ProductCard({
    super.key,
    required this.product,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: onTap,
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
        ),
        child: Padding(
          padding: EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [

              Expanded(
                child: Hero(
                  tag: product.id,
                  child: ClipRRect(
                    borderRadius:
                    BorderRadius.circular(12),
                    child: Image.network(
                      product.thumbnail,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),

              SizedBox(height: 10),

              Text(
                product.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontFamily: AppTheme.primaryFont,
                  fontWeight: FontWeight.w600,
                ),
              ),

              SizedBox(height: 5),

              Text(
                "\$${product.price}",
                style: TextStyle(
                  color: AppTheme.primary,
                  fontFamily: AppTheme.primaryFont,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 5),

              Rating(
                rating: product.rating,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
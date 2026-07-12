import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../../../../core/theme/app_theme.dart';
import '../../domain/entities/cart_entity.dart';

class CartItemCard extends StatelessWidget {
  final CartItemEntity item;

  final VoidCallback onAdd;

  final VoidCallback onRemove;

  const CartItemCard({
    super.key,

    required this.item,

    required this.onAdd,

    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppTheme.white,

        borderRadius: BorderRadius.circular(22),
      ),

      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),

            child: CachedNetworkImage(
              imageUrl: item.thumbnail,
              height: 85,
              width: 85,
              fit: BoxFit.cover,

              placeholder: (context, url) {
                return Container(
                  height: 85,

                  width: 85,

                  color: Colors.grey.shade200,

                  child: const Center(
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                );
              },

              errorWidget: (context, url, error) {
                return Container(
                  height: 85,

                  width: 85,

                  color: Colors.grey.shade200,

                  child: const Icon(Icons.image_not_supported),
                );
              },
            ),
          ),

          const SizedBox(width: 15),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  item.title,

                  maxLines: 1,

                  overflow: TextOverflow.ellipsis,

                  style: TextStyle(
                    fontFamily: AppTheme.primaryFont,

                    fontSize: 16,

                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 8),

                Text(
                  "\$${item.price}",

                  style: TextStyle(
                    fontFamily: AppTheme.primaryFont,

                    color: AppTheme.primary,

                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          Row(
            children: [
              GestureDetector(
                onTap: onRemove,

                child: Container(
                  height: 30,

                  width: 30,

                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),

                    color: Colors.grey.shade100,
                  ),

                  child: const Icon(Icons.remove, size: 18),
                ),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),

                child: Text(
                  "${item.quantity}",

                  style: TextStyle(
                    fontFamily: AppTheme.primaryFont,

                    fontSize: 16,

                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              GestureDetector(
                onTap: onAdd,

                child: Container(
                  height: 30,

                  width: 30,

                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),

                    color: AppTheme.primary,
                  ),

                  child: const Icon(Icons.add, size: 18, color: Colors.white),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

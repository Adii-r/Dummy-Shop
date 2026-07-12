import 'package:flutter/material.dart';

import '../../../../core/theme/app_theme.dart';

class Rating extends StatelessWidget {
  final double rating;

  const Rating({
    super.key,
    required this.rating,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(
          Icons.star,
          color: Colors.amber,
          size: 18,
        ),
        const SizedBox(width: 4),
        Text(
          rating.toStringAsFixed(1),
          style: TextStyle(
            fontFamily: AppTheme.primaryFont,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
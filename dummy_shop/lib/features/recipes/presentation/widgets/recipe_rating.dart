import 'package:flutter/material.dart';

class RecipeRating extends StatelessWidget {
  final double rating;

  const RecipeRating({
    super.key,
    required this.rating,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(
          Icons.star,
          color: Colors.amber,
          size: 18,
        ),
        const SizedBox(width: 3),
        Text(
          rating.toString(),
        ),
      ],
    );
  }
}
import 'package:flutter/material.dart';

class IngredientTile extends StatelessWidget {
  final String ingredient;

  const IngredientTile({
    super.key,
    required this.ingredient,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:
      const EdgeInsets.symmetric(
          vertical: 6),
      child: Row(
        children: [
          const Icon(
            Icons.check_box,
            color: Colors.green,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              ingredient,
            ),
          ),
        ],
      ),
    );
  }
}
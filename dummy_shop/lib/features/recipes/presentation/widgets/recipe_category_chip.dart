import 'package:flutter/material.dart';

import '../../../../core/theme/app_theme.dart';

class RecipeCategoryChip extends StatelessWidget {
  final String title;
  final bool selected;
  final VoidCallback onTap;

  const RecipeCategoryChip({
    super.key,
    required this.title,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin:
        const EdgeInsets.only(right: 10),
        padding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 15,
        ),
        decoration: BoxDecoration(
          color: selected
              ? AppTheme.primary
              : Colors.white,
          borderRadius:
          BorderRadius.circular(30),
          border: Border.all(
            color: AppTheme.primary,
          ),
        ),
        child: Text(
          title,
          style: TextStyle(
            color: selected
                ? Colors.white
                : Colors.black,
            fontFamily:
            AppTheme.primaryFont,
          ),
        ),
      ),
    );
  }
}
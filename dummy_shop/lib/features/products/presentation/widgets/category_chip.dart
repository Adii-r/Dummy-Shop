import 'package:flutter/material.dart';

import '../../../../core/theme/app_theme.dart';

class CategoryChip extends StatelessWidget {
  final String title;
  final bool isSelected;
  final VoidCallback onTap;

  const CategoryChip({
    super.key,
    required this.title,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 10),
      child: ChoiceChip(
        label: Text(
          title,
          style: TextStyle(
            fontFamily: AppTheme.primaryFont,
            color: isSelected
                ? Colors.white
                : Colors.black,
          ),
        ),
        selected: isSelected,
        selectedColor: AppTheme.primary,
        backgroundColor: Colors.grey.shade200,
        onSelected: (_) => onTap(),
      ),
    );
  }
}
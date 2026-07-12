import 'package:flutter/material.dart';

import '../../../../core/theme/app_theme.dart';

class PageIndicator extends StatelessWidget {
  final bool isActive;

  const PageIndicator({
    super.key,
    required this.isActive,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: Duration(milliseconds: 250),
      margin: EdgeInsets.symmetric(horizontal: 4),
      width: isActive ? 24 : 8,
      height: 8,
      decoration: BoxDecoration(
        color: isActive
            ? AppTheme.primary
            : AppTheme.border,
        borderRadius: BorderRadius.circular(20),
      ),
    );
  }
}
import 'package:flutter/material.dart';

import '../../../../core/theme/app_theme.dart';

class SettingTile extends StatelessWidget {
  final String title;
  final bool value;
  final ValueChanged<bool> onChanged;

  const SettingTile({
    super.key,
    required this.title,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SwitchListTile(
      value: value,
      onChanged: onChanged,
      activeThumbColor: AppTheme.primary,
      title: Text(
        title,
        style: TextStyle(
          fontFamily: AppTheme.primaryFont,
        ),
      ),
    );
  }
}
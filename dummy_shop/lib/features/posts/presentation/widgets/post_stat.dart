import 'package:flutter/material.dart';

class PostStat extends StatelessWidget {
  final IconData icon;
  final String value;

  const PostStat({
    super.key,
    required this.icon,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [

        Icon(
          icon,
          size: 20,
        ),

        const SizedBox(width: 5),

        Text(value),
      ],
    );
  }
}
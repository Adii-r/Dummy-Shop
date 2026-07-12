import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../auth/domain/entities/user_entity.dart';

class ProfileHeader extends StatelessWidget {
  final UserEntity user;

  const ProfileHeader({
    super.key,
    required this.user,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          radius: 60,
          backgroundImage: AssetImage('assets/images/avatar.png',),
        ),

        const SizedBox(height: 15),

        Text(
          "${user.firstName} ${user.lastName}",
          style: TextStyle(
            fontFamily: AppTheme.headingFont,
            fontSize: 32,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 5),

        Text(
          user.username,
          style: TextStyle(
            fontFamily: AppTheme.primaryFont,
            color: AppTheme.textSecondary,
          ),
        ),
      ],
    );
  }
}
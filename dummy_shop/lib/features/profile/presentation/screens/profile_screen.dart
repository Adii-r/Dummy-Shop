import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../widgets /logout_dialog.dart';
import '../widgets /profile_header.dart';
import '../widgets /setting_tile.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider);
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: AppTheme.background,
        centerTitle: true,
        title: Text(
          "My Profile",
          style: TextStyle(
            fontFamily: AppTheme.headingFont,
            fontWeight: FontWeight.bold,
            color: AppTheme.textPrimary,
            fontSize: 32,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            user.when(
              data: (user) {
                if (user == null) {
                  return const Center(
                    child: Text("No user found"),
                  );
                }

                return ProfileHeader(user: user);
              },
              loading: () => const Center(
                child: CircularProgressIndicator(),
              ),
              error: (_, __) => const Center(
                child: Text("Failed to load user"),
              ),
            ),

            const SizedBox(height: 40),

            SettingTile(
              title: "Notifications",
              value: true,
              onChanged: (_) {},
            ),

            SettingTile(
              title: "Dark Mode",
              value: false,
              onChanged: (_) {},
            ),

            SettingTile(
              title: "Auto Login",
              value: true,
              onChanged: (_) {},
            ),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () async {
                  final logout =
                  await showDialog<bool>(
                    context: context,
                    builder: (_) =>
                    const LogoutDialog(),
                  );

                  if (logout == true) {
                    context.go('/login');
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                  minimumSize:
                  const Size(double.infinity, 55),
                  shape: RoundedRectangleBorder(
                    borderRadius:
                    BorderRadius.circular(30),
                  ),
                ),
                child: const Text(
                  "Logout",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
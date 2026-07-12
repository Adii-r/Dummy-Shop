import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../cart/presentation/screens/cart_screen.dart';
import '../../../posts/presentation/screens/post_screen.dart';
import '../../../products/presentation/screens/product_screen.dart';
import '../../../profile/presentation/screens/profile_screen.dart';
import '../../../recipes/presentation/screens/recipe_screen.dart';
import '../providers/navigation_provider.dart';

class NavigationScreen extends ConsumerWidget {
  const NavigationScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final currentIndex = ref.watch(navigationProvider);

    final pages = const [
      ProductScreen(),
      RecipeScreen(),
      PostScreen(),
      CartScreen(),
      ProfileScreen(),
    ];

    return Scaffold(
      body: IndexedStack(
        index: currentIndex,
        children: pages,
      ),

      bottomNavigationBar: Container(
        height: 120,
        decoration: const BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30),
          ),
        ),

        child: ClipRRect(
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30),
          ),

          child: BottomNavigationBar(
            currentIndex: currentIndex,

            onTap: (index) {
              ref.read(navigationProvider.notifier).state = index;
            },

            type: BottomNavigationBarType.fixed,

            backgroundColor: Colors.black,

            selectedItemColor: AppTheme.primary,
            unselectedItemColor: Colors.grey,

            selectedLabelStyle: TextStyle(
              fontFamily: AppTheme.primaryFont,
              fontWeight: FontWeight.w600,
            ),

            unselectedLabelStyle: TextStyle(
              fontFamily: AppTheme.primaryFont,
            ),

            items: const [

              BottomNavigationBarItem(
                icon: Icon(Icons.shopping_bag_outlined),
                label: "Products",
              ),

              BottomNavigationBarItem(
                icon: Icon(Icons.restaurant_menu_outlined),
                label: "Recipes",
              ),

              BottomNavigationBarItem(
                icon: Icon(Icons.article_outlined),
                label: "Posts",
              ),

              BottomNavigationBarItem(
                icon: Icon(Icons.shopping_cart_outlined),
                label: "Cart",
              ),

              BottomNavigationBarItem(
                icon: Icon(Icons.person_outline),
                label: "Profile",
              ),
            ],
          ),
        ),
      ),
    );
  }
}
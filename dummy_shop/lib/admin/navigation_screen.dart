import 'package:dummy_shop/admin/products/screens/product_screens.dart';
import 'package:flutter/material.dart';
import 'dashboard/dashboard_screen.dart';
import 'posts/screens/post_screen.dart';
import 'users/screens/user_screen.dart';

class NavigationScreen extends StatefulWidget {
  const NavigationScreen({super.key});

  @override
  State<NavigationScreen> createState() =>
      _NavigationScreenState();
}

class _NavigationScreenState
    extends State<NavigationScreen> {

  int currentIndex = 0;

  late final List<Widget> pages = [
    DashboardScreen(),
    ProductScreen(),
    PostScreen(),
    UserScreen(),
  ];

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: Row(
        children: [

          Container(
            width: 260,
            color: Colors.black,
            padding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 30,
            ),
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [

                const Text(
                  "DummyShop",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 4),

                const Text(
                  "Admin Console",
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 15,
                  ),
                ),

                const SizedBox(height: 50),

                sidebarItem(
                  Icons.dashboard_outlined,
                  "Dashboard",
                  0,
                ),

                sidebarItem(
                  Icons.shopping_bag_outlined,
                  "Products",
                  1,
                ),

                sidebarItem(
                  Icons.article_outlined,
                  "Posts",
                  2,
                ),

                sidebarItem(
                  Icons.people_outline,
                  "Users",
                  3,
                ),

                const Spacer(),

                const Divider(color: Colors.grey),

                const SizedBox(height: 20),

                const CircleAvatar(
                  radius: 24,
                  backgroundImage:
                  NetworkImage(
                    "https://dummyjson.com/icon/emilys/128",
                  ),
                ),

                const SizedBox(height: 12),

                const Text(
                  "Emily Johnson",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 4),

                const Text(
                  "Administrator",
                  style: TextStyle(
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            child: pages[currentIndex],
          ),
        ],
      ),
    );
  }

  Widget sidebarItem(
      IconData icon,
      String title,
      int index,
      ) {
    final selected = currentIndex == index;

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        shape: RoundedRectangleBorder(
          borderRadius:
          BorderRadius.circular(12),
        ),
        tileColor: selected
            ? const Color(0xff6FCF97)
            : Colors.transparent,
        leading: Icon(
          icon,
          color: Colors.white,
        ),
        title: Text(
          title,
          style: const TextStyle(
            color: Colors.white,
          ),
        ),
        onTap: () {
          setState(() {
            currentIndex = index;
          });
        },
      ),
    );
  }
}
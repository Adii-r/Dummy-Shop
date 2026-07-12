import 'package:dummy_shop/features/auth/presentation/screens/login_screen.dart';
import 'package:dummy_shop/features/auth/presentation/screens/splash_screen.dart';
import 'package:dummy_shop/features/onboarding/presentation/screens/onboarding_screen.dart';
import 'package:dummy_shop/features/products/domain/entities/product_entity.dart';
import 'package:dummy_shop/features/products/presentation/screens/image_preview_screen.dart';
import 'package:dummy_shop/features/products/presentation/screens/product_detail_screen.dart';
import 'package:dummy_shop/features/products/presentation/screens/product_screen.dart';
import 'package:go_router/go_router.dart';

import '../../features/comments/presentation/screens/comment_screen.dart';
import '../../features/posts/domain/entities/post_entity.dart';
import '../../features/posts/presentation/screens/add_post_screen.dart';
import '../../features/posts/presentation/screens/post_detail_screen.dart';
import '../../features/posts/presentation/screens/post_screen.dart';
import '../../features/products/presentation/screens/navigation_screen.dart';
import '../../features/profile/presentation/screens/profile_screen.dart';
import '../../features/recipes/domain/entities/recipe_entity.dart';
import '../../features/recipes/presentation/screens/recipe_detail_screen.dart';
import '../../features/recipes/presentation/screens/recipe_screen.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [

    GoRoute(
      path: '/',
      builder: (context, state) => SplashScreen(),
    ),

    GoRoute(
      path: '/onboarding',
      builder: (context, state) => OnboardingScreen(),
    ),

    GoRoute(
      path: '/login',
      builder: (context, state) => LoginScreen(),
    ),

    GoRoute(
      path: '/navigation',
      builder: (context, state) => NavigationScreen(),
    ),

    GoRoute(
      path: '/products',
      builder: (context, state) => ProductScreen(),
    ),

    GoRoute(
      path: '/product-detail',
      builder: (context, state) {
        final product = state.extra as ProductEntity;

        return ProductDetailScreen(
          product: product,
        );
      },
    ),

    GoRoute(
      path: '/image-preview',
      builder: (context, state) {
        final data = state.extra as Map<String, dynamic>;

        return ImagePreviewScreen(
          images: data["images"] as List<String>,
          initialIndex: data["index"] as int,
        );
      },
    ),

    GoRoute(
      path: '/profile',
      builder: (context, state) => ProfileScreen(),
    ),

    GoRoute(
      path: '/recipes',
      builder: (context, state) =>
      const RecipeScreen(),
    ),

    GoRoute(
      path: '/recipe-detail',
      builder: (context, state) {
        final recipe =
        state.extra as RecipeEntity;

        return RecipeDetailScreen(
          recipe: recipe,
        );
      },
    ),

    GoRoute(
      path: "/posts",
      builder: (context, state) =>
      const PostScreen(),
    ),

    GoRoute(
      path: "/add-post",
      builder: (context, state) =>
      const AddPostScreen(),
    ),

    GoRoute(
      path: "/post-detail",
      builder: (context, state) {
        final post =
        state.extra as PostEntity;

        return PostDetailScreen(
          post: post,
        );
      },
    ),

    GoRoute(
      path: "/comments",
      builder: (context, state) {
        final postId = state.extra as int;

        return CommentScreen(
          postId: postId,
        );
      },
    ),

  ],
);
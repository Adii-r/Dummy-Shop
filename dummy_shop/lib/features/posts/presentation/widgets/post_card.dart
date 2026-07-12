import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_theme.dart';
import '../../domain/entities/post_entity.dart';

class PostCard extends StatelessWidget {
  final PostEntity post;

  const PostCard({
    super.key,
    required this.post,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.push(
          "/post-detail",
          extra: post,
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 18),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: const [
            BoxShadow(
              blurRadius: 6,
              color: Colors.black12,
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Row(
              children: [

                const CircleAvatar(
                  radius: 22,
                  child: Icon(Icons.person),
                ),

                const SizedBox(width: 12),

                Text(
                  "User ${post.userId}",
                  style: TextStyle(
                    fontFamily: AppTheme.primaryFont,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 18),

            Text(
              post.body,
              style: TextStyle(
                fontFamily: AppTheme.primaryFont,
                height: 1.5,
              ),
            ),

            const SizedBox(height: 20),

            Row(
              children: [

                const Icon(
                  Icons.thumb_up_alt_outlined,
                  size: 18,
                ),

                const SizedBox(width: 5),

                Text(post.likes.toString()),

                const SizedBox(width: 25),

                const Icon(
                  Icons.comment_outlined,
                  size: 18,
                ),

                const SizedBox(width: 5),

                Text(post.views.toString()),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
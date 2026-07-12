import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../domain/entities/post_entity.dart';
import '../widgets/post_stat.dart';

class PostDetailScreen extends StatelessWidget {

  final PostEntity post;

  const PostDetailScreen({
    super.key,
    required this.post,
  });

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        centerTitle: true,
        title: const Text("Post"),
        leading: IconButton(
          icon:
          const Icon(Icons.arrow_back),
          onPressed: () {
            context.pop();
          },
        ),
      ),

      body: Padding(
        padding:
        const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,

          children: [

            Row(
              children: [

                const CircleAvatar(
                  radius: 24,
                  child:
                  Icon(Icons.person),
                ),

                const SizedBox(width: 15),

                Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,

                  children: [

                    Text(
                      "User ${post.userId}",
                      style: TextStyle(
                        fontFamily:
                        AppTheme.primaryFont,
                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),

                    const Text(
                      "Posted recently",
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 25),

            Text(
              post.body,
              style: TextStyle(
                fontFamily:
                AppTheme.primaryFont,
                fontSize: 16,
                height: 1.5,
              ),
            ),

            const SizedBox(height: 25),

            Row(
              children: [

                PostStat(
                  icon:
                  Icons.thumb_up_alt,
                  value:
                  post.likes.toString(),
                ),

                const SizedBox(width: 25),

                PostStat(
                  icon:
                  Icons.thumb_down_alt,
                  value:
                  post.dislikes
                      .toString(),
                ),
              ],
            ),

            const Spacer(),

            PrimaryButton(
              text: "View Comments",
              onPressed: () {
                context.push(
                  "/comments",
                  extra: post.id,
                );
              },
            )
          ],
        ),
      ),
    );
  }
}
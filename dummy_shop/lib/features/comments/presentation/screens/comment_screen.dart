import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_theme.dart';
import '../../domain/entities/comment_entity.dart';
import '../providers/comment_provider.dart';
import '../widgets/comment_card.dart';

class CommentScreen extends ConsumerStatefulWidget {
  final int postId;

  const CommentScreen({
    super.key,
    required this.postId,
  });

  @override
  ConsumerState<CommentScreen> createState() =>
      _CommentScreenState();
}

class _CommentScreenState
    extends ConsumerState<CommentScreen> {
  final TextEditingController controller =
  TextEditingController();

  bool loading = true;
  bool posting = false;

  List<CommentEntity> comments = [];

  @override
  void initState() {
    super.initState();
    loadComments();
  }

  Future<void> loadComments() async {
    try {
      final data = await ref
          .read(getCommentsProvider)
          .call(widget.postId);

      setState(() {
        comments = data;
        loading = false;
      });
    } catch (e) {
      setState(() {
        loading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString()),
        ),
      );
    }
  }

  Future<void> addComment() async {
    if (controller.text.trim().isEmpty) {
      return;
    }

    setState(() {
      posting = true;
    });

    try {
      final newComment = await ref
          .read(addCommentProvider)
          .call(
        widget.postId,
        controller.text.trim(),
      );

      setState(() {
        comments.insert(0, newComment);
      });

      controller.clear();
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString()),
        ),
      );
    }

    setState(() {
      posting = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,

      appBar: AppBar(
        backgroundColor: AppTheme.background,
        centerTitle: true,
        title: const Text("Comments"),
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: const Icon(Icons.arrow_back),
        ),
      ),

      body: Column(
        children: [
          Expanded(
            child: loading
                ? const Center(
              child:
              CircularProgressIndicator(),
            )
                : ListView.builder(
              padding:
              const EdgeInsets.all(16),
              itemCount: comments.length,
              itemBuilder: (context, index) {
                return CommentCard(
                  comment: comments[index],
                );
              },
            ),
          ),

          SafeArea(
            child: Padding(
              padding:
              const EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: controller,
                      decoration:
                      InputDecoration(
                        hintText:
                        "Write a comment...",
                        filled: true,
                        fillColor:
                        Colors.white,
                        border:
                        OutlineInputBorder(
                          borderRadius:
                          BorderRadius.circular(
                              30),
                          borderSide:
                          BorderSide.none,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 10),

                  CircleAvatar(
                    radius: 25,
                    backgroundColor:
                    AppTheme.primary,
                    child: IconButton(
                      onPressed:
                      posting ? null : addComment,
                      icon: posting
                          ? const SizedBox(
                        width: 18,
                        height: 18,
                        child:
                        CircularProgressIndicator(
                          strokeWidth: 2,
                          color:
                          Colors.white,
                        ),
                      )
                          : const Icon(
                        Icons.send,
                        color: Colors.white,
                      ),
                    ),
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
}
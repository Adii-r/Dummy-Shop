import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/widgets/primary_button.dart';
import '../providers/post_provider.dart';

class AddPostScreen extends ConsumerStatefulWidget {
  const AddPostScreen({super.key});

  @override
  ConsumerState<AddPostScreen> createState() =>
      _AddPostScreenState();
}

class _AddPostScreenState
    extends ConsumerState<AddPostScreen> {

  final controller =
  TextEditingController();

  bool loading = false;

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Create Post"),
      ),

      body: Padding(
        padding:
        const EdgeInsets.all(20),

        child: Column(

          children: [

            Expanded(
              child: TextField(
                controller: controller,
                maxLines: null,
                expands: true,
                decoration:
                const InputDecoration(
                  hintText:
                  "What's on your mind?",
                  border:
                  OutlineInputBorder(),
                ),
              ),
            ),

            const SizedBox(height: 20),

            PrimaryButton(
              text: loading
                  ? "Posting..."
                  : "Post",
                onPressed: () async {
                  if (controller.text.trim().isEmpty) return;

                  setState(() {
                    loading = true;
                  });

                  try {
                    await ref
                        .read(createPostProvider)
                        .call(controller.text.trim());

                    if (mounted) {
                      Navigator.pop(context, true);
                    }
                  } catch (e) {
                    if (!mounted) return;

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(e.toString()),
                      ),
                    );
                  } finally {
                    if (mounted) {
                      setState(() {
                        loading = false;
                      });
                    }
                  }
                }
            )
          ],
        ),
      ),
    );
  }
}
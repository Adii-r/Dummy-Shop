import 'package:dio/dio.dart';

import '../models/comment_model.dart';

class CommentDataSource {
  final Dio dio;

  CommentDataSource(this.dio);

  Future<List<CommentModel>> getComments(
      int postId,
      ) async {
    final response =
    await dio.get(
      "/comments/post/$postId",
    );

    return (response.data["comments"] as List)
        .map(
          (e) => CommentModel.fromJson(e),
    )
        .toList();
  }

  Future<CommentModel> addComment(
      int postId,
      String body,
      ) async {
    final response = await dio.post(
      "/comments/add",
      data: {
        "body": body,
        "postId": postId,
        "userId": 1,
      },
    );

    return CommentModel.fromJson(
      response.data,
    );
  }
}
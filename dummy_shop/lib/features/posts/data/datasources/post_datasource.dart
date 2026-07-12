import 'package:dio/dio.dart';

import '../models/post_model.dart';

class PostDataSource {
  final Dio dio;

  PostDataSource(this.dio);

  Future<List<PostModel>> getPosts() async {
    final response = await dio.get("/posts");

    return (response.data["posts"] as List)
        .map((e) => PostModel.fromJson(e))
        .toList();
  }

  Future<PostModel> getPost(
      int id,
      ) async {
    final response =
    await dio.get("/posts/$id");

    return PostModel.fromJson(
      response.data,
    );
  }

  Future<PostModel> createPost(
      String body,
      ) async {
    final response = await dio.post(
      "/posts/add",
      data: {
        "body": body,
        "userId": 1,
      },
    );

    return PostModel.fromJson(
      response.data,
    );
  }
}
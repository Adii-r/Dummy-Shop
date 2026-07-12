import '../entities/post_entity.dart';

abstract class PostRepository {
  Future<List<PostEntity>> getPosts();

  Future<PostEntity> getPost(
      int id,
      );

  Future<PostEntity> createPost(
      String body,
      );
}
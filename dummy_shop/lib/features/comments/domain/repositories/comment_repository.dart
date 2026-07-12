import '../entities/comment_entity.dart';

abstract class CommentRepository {
  Future<List<CommentEntity>> getComments(
      int postId,
      );

  Future<CommentEntity> addComment(
      int postId,
      String body,
      );
}
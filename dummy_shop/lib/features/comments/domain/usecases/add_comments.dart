import '../entities/comment_entity.dart';
import '../repositories/comment_repository.dart';

class AddComment {
  final CommentRepository repository;

  AddComment(this.repository);

  Future<CommentEntity> call(
      int postId,
      String body,
      ) {
    return repository.addComment(
      postId,
      body,
    );
  }
}
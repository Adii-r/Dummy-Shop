import '../entities/comment_entity.dart';
import '../repositories/comment_repository.dart';

class GetComments {
  final CommentRepository repository;

  GetComments(this.repository);

  Future<List<CommentEntity>> call(
      int postId,
      ) {
    return repository.getComments(postId);
  }
}
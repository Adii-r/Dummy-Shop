import '../../domain/entities/comment_entity.dart';
import '../../domain/repositories/comment_repository.dart';
import '../datasources/comment_datasource.dart';

class CommentRepositoryImpl
    implements CommentRepository {

  final CommentDataSource datasource;

  CommentRepositoryImpl(this.datasource);

  @override
  Future<List<CommentEntity>> getComments(
      int postId) {
    return datasource.getComments(postId);
  }

  @override
  Future<CommentEntity> addComment(
      int postId,
      String body) {
    return datasource.addComment(
      postId,
      body,
    );
  }
}
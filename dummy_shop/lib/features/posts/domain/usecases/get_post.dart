import '../entities/post_entity.dart';
import '../repositories/post_repository.dart';

class GetPost {
  final PostRepository repository;

  GetPost(this.repository);

  Future<PostEntity> call(int id) {
    return repository.getPost(id);
  }
}
import '../entities/post_entity.dart';
import '../repositories/post_repository.dart';

class CreatePost {
  final PostRepository repository;

  CreatePost(this.repository);

  Future<PostEntity> call(String body) {
    return repository.createPost(body);
  }


}
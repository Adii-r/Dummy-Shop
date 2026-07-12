import '../../domain/entities/post_entity.dart';
import '../../domain/repositories/post_repository.dart';
import '../datasources/post_datasource.dart';

class PostRepositoryImpl implements PostRepository {
  final PostDataSource datasource;

  PostRepositoryImpl(this.datasource);

  @override
  Future<List<PostEntity>> getPosts() {
    return datasource.getPosts();
  }

  @override
  Future<PostEntity> getPost(int id) {
    return datasource.getPost(id);
  }

  @override
  Future<PostEntity> createPost(String body) {
    return datasource.createPost(body);
  }
}
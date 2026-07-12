import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/network/dio_client.dart';
import '../../data/datasources/post_datasource.dart';
import '../../data/repositories/post_repository_impl.dart';
import '../../domain/repositories/post_repository.dart';
import '../../domain/usecases/create_post.dart';
import '../../domain/usecases/get_post.dart';
import '../../domain/usecases/get_posts.dart';

final postDatasourceProvider =
Provider<PostDataSource>((ref) {
  return PostDataSource(
    DioClient().dio,
  );
});

final postRepositoryProvider =
Provider<PostRepository>((ref) {
  return PostRepositoryImpl(
    ref.read(postDatasourceProvider),
  );
});

final getPostsProvider =
Provider<GetPosts>((ref) {
  return GetPosts(
    ref.read(postRepositoryProvider),
  );
});

final getPostProvider =
Provider<GetPost>((ref) {
  return GetPost(
    ref.read(postRepositoryProvider),
  );
});

final createPostProvider =
Provider<CreatePost>((ref) {
  return CreatePost(
    ref.read(postRepositoryProvider),
  );
});
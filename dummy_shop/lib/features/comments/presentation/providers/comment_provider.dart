import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/network/dio_client.dart';
import '../../data/datasources/comment_datasource.dart';
import '../../data/repositories/comment_repository_impl.dart';
import '../../domain/repositories/comment_repository.dart';
import '../../domain/usecases/add_comments.dart';
import '../../domain/usecases/get_comments.dart';

final commentDatasourceProvider =
Provider<CommentDataSource>((ref) {
  return CommentDataSource(
    DioClient().dio,
  );
});

final commentRepositoryProvider =
Provider<CommentRepository>((ref) {
  return CommentRepositoryImpl(
    ref.read(commentDatasourceProvider),
  );
});

final getCommentsProvider =
Provider<GetComments>((ref) {
  return GetComments(
    ref.read(commentRepositoryProvider),
  );
});

final addCommentProvider =
Provider<AddComment>((ref) {
  return AddComment(
    ref.read(commentRepositoryProvider),
  );
});
import '../../domain/entities/comment_entity.dart';

class CommentModel extends CommentEntity {
  const CommentModel({
    required super.id,
    required super.body,
    required super.postId,
    required super.likes,
    required super.username,
  });

  factory CommentModel.fromJson(
      Map<String, dynamic> json,
      ) {
    return CommentModel(
      id: json["id"] ?? 0,
      body: json["body"] ?? "",
      postId: json["postId"] ?? 0,
      likes: json["likes"] ?? 0,
      username: json["user"] != null
          ? json["user"]["username"] ?? "Unknown User"
          : "You",
    );
  }
}
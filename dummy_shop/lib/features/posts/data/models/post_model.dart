import '../../domain/entities/post_entity.dart';

class PostModel extends PostEntity {
  const PostModel({
    required super.id,
    required super.body,
    required super.userId,
    required super.likes,
    required super.dislikes,
    required super.views,
  });

  factory PostModel.fromJson(Map<String, dynamic> json) {
    final reactions = json["reactions"];

    return PostModel(
      id: json["id"] ?? 0,
      body: json["body"] ?? "",
      userId: json["userId"] ?? 0,
      likes: reactions != null ? reactions["likes"] ?? 0 : json["likes"] ?? 0,
      dislikes: reactions != null ? reactions["dislikes"] ?? 0 : json["dislikes"] ?? 0,
      views: json["views"] ?? 0,
    );
  }
}
class PostEntity {
  final int id;
  final String body;
  final int userId;
  final int likes;
  final int dislikes;
  final int views;

  const PostEntity({
    required this.id,
    required this.body,
    required this.userId,
    required this.likes,
    required this.dislikes,
    required this.views,
  });
}
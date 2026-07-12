class CommentEntity {
  final int id;
  final String body;
  final int postId;
  final int likes;
  final String username;

  const CommentEntity({
    required this.id,
    required this.body,
    required this.postId,
    required this.likes,
    required this.username,
  });
}
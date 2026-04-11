class Comment {
  final String user;
  final String text;
  final List<Comment> replies;

  Comment({
    required this.user,
    required this.text,
    this.replies = const [],
  });
}
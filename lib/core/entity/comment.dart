import 'user.dart';

class Comment {
  final int id;
  final String content;
  final DateTime createdDateTime;
  final User user;

  Comment({
    required this.id,
    required this.content,
    required this.createdDateTime,
    required this.user,
  });
}
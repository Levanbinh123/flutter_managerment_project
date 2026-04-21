import 'user.dart';

class Message {
  final int id;
  final String content;
  final DateTime createdAt;
  final int chatId;
  final User? sender;

  Message({
    required this.id,
    required this.content,
    required this.createdAt,
    required this.chatId,
    this.sender,
  });
}
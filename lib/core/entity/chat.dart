import 'message.dart';
import 'user.dart';

class Chat {
  final int id;
  final String name;
  final int? projectId;
  final List<Message> messages;
  final List<User> users;

  Chat({
    required this.id,
    required this.name,
    this.projectId,
    required this.messages,
    required this.users,
  });
}
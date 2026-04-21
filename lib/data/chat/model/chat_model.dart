

import 'package:flutter_project_managerment/data/message/message_model.dart';
import 'package:flutter_project_managerment/data/user/user_model.dart';

class ChatModel {
  final int id;
  final String name;
  final int? projectId;
  final List<MessageModel> messages;
  final List<UserModel> users;

  ChatModel({
    required this.id,
    required this.name,
    this.projectId,
    required this.messages,
    required this.users,
  });

  factory ChatModel.fromJson(Map<String, dynamic> json) {
    return ChatModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? "",
      projectId: json['projectId'],

      messages: (json['messages'] as List?)
          ?.map((e) => MessageModel.fromJson(e))
          .toList() ??
          [],

      users: (json['users'] as List?)
          ?.map((e) => UserModel.fromJson(e))
          .toList() ??
          [],
    );
  }


}
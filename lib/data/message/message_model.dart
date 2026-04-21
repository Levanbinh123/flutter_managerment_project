

import 'package:flutter_project_managerment/data/user/user_model.dart';

class MessageModel {
  final int id;
  final String content;
  final DateTime createdAt;
  final int chatId;
  final UserModel? sender;

  MessageModel({
    required this.id,
    required this.content,
    required this.createdAt,
    required this.chatId,
    this.sender,
  });

  factory MessageModel.fromJson(Map<String, dynamic> json) {
    return MessageModel(
      id: json['id'] ?? 0,
      content: json['content'] ?? '',
      createdAt:
      DateTime.tryParse(json['createdAt'] ?? '') ?? DateTime.now(),
      chatId: json['chatId'] ?? 0,
      sender: json['sender'] != null
          ? UserModel.fromJson(json['sender'])
          : null,
    );
  }


}
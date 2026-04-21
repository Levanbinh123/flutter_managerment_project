import 'package:flutter_project_managerment/core/entity/chat.dart';
import 'package:flutter_project_managerment/core/mappers/message_mapper.dart';
import 'package:flutter_project_managerment/core/mappers/user_mapper.dart';
import 'package:flutter_project_managerment/data/chat/model/chat_model.dart';

class ChatMapper {

  static Chat toEntity(ChatModel model) {
    return Chat(
      id: model.id,
      name: model.name,
      projectId: model.projectId,

      messages: model.messages
          .map((e) => MessageMapper.toEntity(e)) // Gọi mapper của Message
          .toList(),

      users: model.users
          .map((e) => UserMapper.toEntity(e)) // UserModel → User
          .toList(),
    );
  }
}
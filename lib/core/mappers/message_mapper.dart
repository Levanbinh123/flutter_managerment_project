  import 'package:flutter_project_managerment/core/entity/message.dart';
import 'package:flutter_project_managerment/core/mappers/user_mapper.dart';
import 'package:flutter_project_managerment/data/message/message_model.dart';


class MessageMapper {
  static Message toEntity(MessageModel model) {
    return Message(
      id: model.id,
      content: model.content,
      createdAt: model.createdAt,
      chatId: model.chatId,

      sender: model.sender != null
          ? UserMapper.toEntity(model.sender!)
          : null,
    );
  }
}
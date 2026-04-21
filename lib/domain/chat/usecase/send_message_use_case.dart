import 'package:dartz/dartz.dart';

import '../../../data/chat/source/chat.dart';
import '../../../service_locator.dart';
import '../repositories/chat_repo.dart';

class SendMessageUseCase{
  Future<Either> call({
    required int projectId,
    required String content,
  }) {
    return sl<ChatRepository>().sendMessage(
      projectId: projectId,
      content: content,
    );
  }
}
import 'package:dartz/dartz.dart';
import '../../../service_locator.dart';
import '../repositories/chat_repo.dart';

class GetMessagesUseCase {
  Future<Either> call(int projectId)async {
    return await sl<ChatRepository>().getMessages(projectId);
  }
}
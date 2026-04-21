import 'package:dartz/dartz.dart';

import '../../../domain/chat/repositories/chat_repo.dart';
import '../../../service_locator.dart';
import '../source/chat.dart';

class ChatRepositoryImpl extends ChatRepository{

  @override
  Future<Either<dynamic, dynamic>> getMessages(int projectId) async{
  final returnedData=await sl<ChatService>().getMessages(projectId);
  return returnedData.fold(
        (error) {
      return Left(error);
    },
        (data) {
      // list message từ backend
      final messages = List.from(data).map((item) {
        return item; // nếu có model thì map ở đây
      }).toList();

      return Right(messages);
    },
  );

  }

  @override
  Future<Either<dynamic, dynamic>> sendMessage({ required int projectId, required String content})async {
    var returnedData = await sl<ChatService>().sendMessage(
      projectId: projectId,
      content: content,
    );

    return returnedData.fold(
          (error) {
        return Left(error);
      },
          (data) {
        // backend trả message object
        final message = data;
        return Right(message);
      },
    );
  }
  
}
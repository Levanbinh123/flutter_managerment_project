import 'package:dartz/dartz.dart';

abstract class ChatRepository{
  Future<Either> sendMessage({
    required int projectId,
    required String content,
  });
  Future<Either> getMessages(int projectId);
}
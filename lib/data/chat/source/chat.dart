import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

import '../../../core/network/dio_client.dart';
import '../../../service_locator.dart';

abstract class ChatService{
  Future<Either> sendMessage({
    required int projectId,
    required String content,
  });
  Future<Either> getMessages(int projectId);
}
class ChatApiServiceImpl extends ChatService{
  @override
  Future<Either<dynamic, dynamic>> getMessages(int projectId) async{
    try{
        var reponse=await sl<DioClient>().get(
          "/api/message/chat/$projectId"
        );
        return Right(reponse.data);
    }on DioException catch(e){
      return Left(e.response?.data['message'] ?? "Error");
    }
  }

  @override
  Future<Either<dynamic, dynamic>> sendMessage({ required int projectId, required String content})async {
    try{
      var response=await sl<DioClient>().post(
          "/api/message/send",
          data:{
            "projectId": projectId,
            "content": content,
          }
      );
      return Right(response.data);
    }on DioException catch(e){
      return Left(e.response?.data['message'] ?? "Error");
    }
  }
  
}
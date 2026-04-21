import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter_project_managerment/core/network/dio_client.dart';

import '../../../service_locator.dart';

abstract class IssueService{
  Future<Either> getIssueById(int issueId);
  Future<Either> getIssuesByProject(int projectId);
  Future<Either>createIssue(Map<String, dynamic> data);
  Future<Either>deleteIssue(int issueId);
  Future<Either>updateIssueStatus(int issueId, String status);
  Future<Either>assingUser(int issueId, int userId);
}
class IssueApiServiceImpl extends IssueService{
  final String baseUrl="api/issues";
  Future<Either<dynamic, dynamic>>getIssueById(int issueId)async{
    try{
      var reponse=await sl<DioClient>().get(
        '$baseUrl/$issueId'
      );
      print("kiem tra issue id");
      print(reponse);
      return Right(reponse.data);

    }on DioException catch(e){
      return Left(e.response?.data['message']??"error");
    }
  }

  @override
  Future<Either<dynamic, dynamic>> assingUser(int issueId, int userId)async {
    try {
      var response = await sl<DioClient>().put(
        '$baseUrl/$issueId/assignee/$userId',
      );
      return Right(response.data);
    } on DioException catch (e) {
      return Left(e.response?.data['message'] ?? "Error");
    }
  }

  @override
  Future<Either<dynamic, dynamic>> createIssue(Map<String, dynamic> data)async {
    try {
      var response = await sl<DioClient>().post(
        baseUrl,
        data: data,
      );
      return Right(response.data);
    } on DioException catch (e) {
      return Left(e.response?.data['message'] ?? "Error");
    }
  }

  @override
  Future<Either<dynamic, dynamic>> deleteIssue(int issueId)async {
   try{
     var reposne=await sl<DioClient>().delete(
       '$baseUrl/$issueId'
     );
     return Right(reposne.data);
   }on DioException catch(e){
     return Left(e.response?.data["message"]??"Error");
   }
  }

  @override
  Future<Either<dynamic, dynamic>> getIssuesByProject(int projectId)async {
   try{
     var reposne=await sl<DioClient>().get(
       '$baseUrl/project/$projectId'
     );
     return Right(reposne.data);
   }
   on DioException catch(e){
     return Left(e.response?.data['message']??"Error");
   }
  }

  @override
  Future<Either<dynamic, dynamic>> updateIssueStatus(int issueId, String status) async{
    try {
      var response = await sl<DioClient>().put(
        '$baseUrl/$issueId/status/$status',
      );
      return Right(response.data);
    } on DioException catch (e) {
      return Left(e.response?.data['message'] ?? "Error");
    }
  }
}
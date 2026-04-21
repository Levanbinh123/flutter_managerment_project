import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

import '../../../core/constants/api_url.dart';
import '../../../core/network/dio_client.dart';
import '../../../service_locator.dart';

abstract class ProjectService {
  Future<Either> getProjects({String? category, String? tag});
  Future<Either> getProjectById(int projectId);
  Future<Either> createProject(Map<String, dynamic> data);
  Future<Either> updateProject(int projectId, Map<String, dynamic> data);
  Future<Either> deleteProject(int projectId);

  Future<Either> searchProjects(String keyword);
  Future<Either> getChatByProjectId(int projectId);

  Future<Either> inviteUser(String email, int projectId);
  Future<Either> acceptInvitation(String token);
}
class ProjectApiServiceImpl extends ProjectService {
  @override
  Future<Either> getProjects({String? category, String? tag}) async {
    try {
      final response = await sl<DioClient>().get(
        ApiUrl.projects,
        queryParameters: {
          if (category != null) "category": category,
          if (tag != null) "tag": tag,
        },
      );

      print(" STATUS CODE: ${response.statusCode}");
      print(" DATA RAW: ${response.data}");

      return Right(response.data);
    } on DioException catch (e) {
      return Left(e.response?.data['message']);
    }
  }

  @override
  Future<Either> getProjectById(int projectId) async {
    try {
      final response = await sl<DioClient>().get(
        '${ApiUrl.projects}/$projectId',
      );

      return Right(response.data);
    } on DioException catch (e) {
      return Left(e.response?.data['message']);
    }
  }

  @override
  Future<Either> createProject(Map<String, dynamic> data) async {
    try {
      final response = await sl<DioClient>().post(
        ApiUrl.projects,
        data: data,
      );

      return Right(response.data);
    } on DioException catch (e) {
      return Left(e.response?.data['message']);
    }
  }

  @override
  Future<Either> updateProject(int projectId, Map<String, dynamic> data) async {
    try {
      final response = await sl<DioClient>().patch(
        '${ApiUrl.projects}/$projectId',
        data: data,
      );

      return Right(response.data);
    } on DioException catch (e) {
      return Left(e.response?.data['message']);
    }
  }

  @override
  Future<Either> deleteProject(int projectId) async {
    try {
      final response = await sl<DioClient>().delete(
        '${ApiUrl.projects}/$projectId',
      );

      return Right(response.data);
    } on DioException catch (e) {
      return Left(e.response?.data['message']);
    }
  }

  @override
  Future<Either> searchProjects(String keyword) async {
    try {
      final response = await sl<DioClient>().get(
        ApiUrl.searchProject,
        queryParameters: {
          "keyword": keyword,
        },
      );

      return Right(response.data);
    } on DioException catch (e) {
      return Left(e.response?.data['message']);
    }
  }

  @override
  Future<Either> getChatByProjectId(int projectId) async {
    try {
      final response = await sl<DioClient>().get(
        '${ApiUrl.projects}/$projectId/chat',
      );

      return Right(response.data);
    } on DioException catch (e) {
      return Left(e.response?.data['message']);
    }
  }

  @override
  Future<Either> inviteUser(String email, int projectId) async {
    try {
      final response = await sl<DioClient>().post(
        ApiUrl.projectInvite,
        data: {
          "email": email,
          "projectId": projectId,
        },
      );

      return Right(response.data);
    } on DioException catch (e) {
      return Left(e.response?.data['message']);
    }
  }

  @override
  Future<Either> acceptInvitation(String token) async {
    try {
      final response = await sl<DioClient>().get(
        ApiUrl.acceptInvitation,
        queryParameters: {
          "token": token,
        },
      );
      print(response);

      return Right(response.data);
    } on DioException catch (e) {
      return Left(e.response?.data['message']);
    }
  }
}
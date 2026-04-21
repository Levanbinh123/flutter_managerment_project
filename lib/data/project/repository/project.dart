import 'package:dartz/dartz.dart';
import 'package:flutter_project_managerment/data/project/source/project_service.dart';
import 'package:flutter_project_managerment/domain/project/dto/create_project_params.dart';

import '../../../domain/project/repositories/project.dart';
import '../../../service_locator.dart';

class ProjectRepositoryImpl extends ProjectRepository {
  final ProjectService service;

  ProjectRepositoryImpl(this.service);

  @override
  Future<Either> getProjects({String? category, String? tag}) async {
    final result = await service.getProjects(
      category: category,
      tag: tag,
    );

    print(" REPOSITORY RESULT: $result");

    return result.fold(
          (error) => Left(error),
          (data) => Right(data),
    );
  }

  @override
  Future<Either> getProjectById(int projectId) async {
    final result = await sl<ProjectService>().getProjectById(projectId);

    return result.fold(
          (error) => Left(error),
          (data) => Right(data),
    );
  }

  @override
  Future<Either> createProject(CreateProjectsParams params) async {
    final result = await sl<ProjectService>().createProject(params.toJson());

    return result.fold(
          (error) => Left(error),
          (data) => Right(data),
    );
  }

  @override
  Future<Either> updateProject(int projectId, Map<String, dynamic> data) async {
    final result = await sl<ProjectService>().updateProject(projectId, data);

    return result.fold(
          (error) => Left(error),
          (data) => Right(data),
    );
  }

  @override
  Future<Either> deleteProject(int projectId) async {
    final result = await sl<ProjectService>().deleteProject(projectId);

    return result.fold(
          (error) => Left(error),
          (data) => Right(data),
    );
  }

  @override
  Future<Either> searchProjects(String keyword) async {
    final result = await sl<ProjectService>().searchProjects(keyword);

    return result.fold(
          (error) => Left(error),
          (data) => Right(data),
    );
  }

  @override
  Future<Either> getChatByProjectId(int projectId) async {
    final result = await sl<ProjectService>().getChatByProjectId(projectId);

    return result.fold(
          (error) => Left(error),
          (data) => Right(data),
    );
  }

  @override
  Future<Either> inviteUser(String email, int projectId) async {
    final result = await sl<ProjectService>().inviteUser(email, projectId);

    return result.fold(
          (error) => Left(error),
          (data) => Right(data),
    );
  }

  @override
  Future<Either> acceptInvitation(String token) async {
    final result = await sl<ProjectService>().acceptInvitation(token);
    print("acceptInvitation repository");
    print(result);
    return result.fold(
          (error) => Left(error),
          (data) => Right(data),
    );
  }
}
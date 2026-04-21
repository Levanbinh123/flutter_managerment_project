import 'package:dartz/dartz.dart';
import 'package:flutter_project_managerment/domain/project/dto/create_project_params.dart';

abstract class ProjectRepository {
  Future<Either> getProjects({String? category, String? tag});
  Future<Either> getProjectById(int projectId);

  Future<Either> createProject(CreateProjectsParams params);
  Future<Either> updateProject(int projectId, Map<String, dynamic> data);
  Future<Either> deleteProject(int projectId);

  Future<Either> searchProjects(String keyword);

  Future<Either> getChatByProjectId(int projectId);

  Future<Either> inviteUser(String email, int projectId);

  Future<Either> acceptInvitation(String token);
}
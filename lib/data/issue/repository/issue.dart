
import 'package:dartz/dartz.dart';
import 'package:flutter_project_managerment/data/issue/source/issue.dart';

import '../../../domain/issue/repositories/issue.dart';
import '../../../service_locator.dart';

class IssueRepositoryImpl extends IssueRepository{
  @override
  Future<Either<dynamic, dynamic>> assignUser(int issueId, int userId)async {
    return  await sl<IssueService>().assingUser(issueId, userId);
  }

  @override
  Future<Either<dynamic, dynamic>> createIssue(Map<String, dynamic> data)async {
    return await sl<IssueService>().createIssue(data);
  }

  @override
  Future<Either<dynamic, dynamic>> deleteIssue(int issueId)async {
    return await sl<IssueService>().deleteIssue(issueId);
  }

  @override
  Future<Either<dynamic, dynamic>> getIssueById(int issueId) async{
    return await sl<IssueService>().getIssueById(issueId);
  }

  @override
  Future<Either<dynamic, dynamic>> getIssuesByProject(int projectId)async {
      return await sl<IssueService>().getIssuesByProject(projectId);
  }

  @override
  Future<Either<dynamic, dynamic>> updateIssueStatus(int issueId, String status)async {
    return await sl<IssueService>().updateIssueStatus(issueId, status);
  }
  
}

import 'package:dartz/dartz.dart';

abstract class IssueRepository {
  Future<Either> getIssueById(int issueId);
  Future<Either> getIssuesByProject(int projectId);
  Future<Either> createIssue(Map<String, dynamic> data);
  Future<Either> deleteIssue(int issueId);
  Future<Either> updateIssueStatus(int issueId, String status);
  Future<Either> assignUser(int issueId, int userId);
}
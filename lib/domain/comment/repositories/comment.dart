import 'package:dartz/dartz.dart';

abstract class CommentRepository{
  Future<Either> getCommentByIssue(int issueId);
  Future<Either>createComment({
    required int issueId,
    required String content
});
  Future<Either>deleteComment(int commentId);
}
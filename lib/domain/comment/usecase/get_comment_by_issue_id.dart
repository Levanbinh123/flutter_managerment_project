import 'package:dartz/dartz.dart';
import '../../../core/usecase/usecase.dart';
import '../../../service_locator.dart';
import '../repositories/comment.dart';

class GetCommentsByIssueUseCase extends UseCase<Either, int> {
  @override
  Future<Either> call(int issueId) async {
    return await sl<CommentRepository>()
        .getCommentByIssue(issueId);
  }
}
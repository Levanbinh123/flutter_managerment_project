import 'package:dartz/dartz.dart';
import '../../../core/usecase/usecase.dart';
import '../../../service_locator.dart';
import '../repositories/comment.dart';

class DeleteCommentUseCase extends UseCase<Either, int> {
  @override
  Future<Either> call(int commentId) async {
    return await sl<CommentRepository>()
        .deleteComment(commentId);
  }
}
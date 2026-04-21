import 'package:dartz/dartz.dart';

import '../../../core/usecase/usecase.dart';
import '../../../service_locator.dart';
import '../repositories/comment.dart';
import 'dto/create__comment_params.dart';

class CreateCommentUseCase extends UseCase<Either, CreateCommentParams> {
  @override
  Future<Either> call(CreateCommentParams params) async {
    return await sl<CommentRepository>().createComment(
 issueId: params.issueId, content: params.content,
    );
  }
}
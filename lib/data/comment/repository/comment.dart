import 'package:dartz/dartz.dart';

import '../../../core/mappers/comment_mapper.dart';
import '../../../domain/comment/repositories/comment.dart';
import '../../../service_locator.dart';
import '../model/comment_model.dart';
import '../source/comment.dart';

class CommentRepositoryImpl extends CommentRepository{
  @override
  Future<Either<dynamic, dynamic>> createComment({required int issueId, required String content})async {
    var returnedData = await sl<CommentService>().createComment({
      "issueId": issueId,
      "content": content,
    });

    return returnedData.fold(
          (error) {
        return Left(error);
      },
          (data) {
        var comment = CommentMapper.toEntity(
            CommentModel.fromJson(data));

        return Right(comment);
      },
    );
  }

  @override
  Future<Either<dynamic, dynamic>> deleteComment(int commentId) async{
    var returnedData =
        await sl<CommentService>().deleteComment(commentId);

    return returnedData.fold(
          (error) {
        return Left(error);
      },
          (data) {
        return Right(data); // chỉ trả message
      },
    );
  }

  @override
  Future<Either<dynamic, dynamic>> getCommentByIssue(int issueId)async {
    var returnedData =
        await sl<CommentService>().getCommentsByIssue(issueId);

    return returnedData.fold(
          (error) {
        return Left(error);
      },
          (data) {
        var comments = List.from(data)
            .map((item) => CommentMapper.toEntity(
            CommentModel.fromJson(item)))
            .toList();

        return Right(comments);
      },
    );
  }
  }



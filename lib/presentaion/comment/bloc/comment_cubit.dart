import 'package:bloc/bloc.dart';

import '../../../domain/comment/usecase/create_comment.dart';
import '../../../domain/comment/usecase/delete_comment.dart';
import '../../../domain/comment/usecase/dto/create__comment_params.dart';
import '../../../domain/comment/usecase/get_comment_by_issue_id.dart';
import '../../../service_locator.dart';
import 'comment_state.dart';

class CommentCubit extends Cubit<CommentState> {
  int? currentIssueId;

  CommentCubit() : super(const CommentState());

  /// LOAD
  Future<void> getCommentsByIssue(int issueId) async {
    currentIssueId = issueId;
    emit(state.copyWith(isLoading: true));

    var result =
    await sl<GetCommentsByIssueUseCase>().call(issueId);

    result.fold(
          (error) => emit(state.copyWith(
        isLoading: false,
        errorMessage: error,
      )),
          (data) => emit(state.copyWith(
        isLoading: false,
        comments: data,
      )),
    );
  }

  /// CREATE
  Future<void> createComment(int issueId, String content) async {
    var result = await sl<CreateCommentUseCase>()
        .call(CreateCommentParams(issueId, content));

    result.fold(
          (error) => emit(state.copyWith(errorMessage: error)),
          (_) async {
        await getCommentsByIssue(issueId); //  reload lại
      },
    );
  }

  /// DELETE ( remove local)
  Future<void> deleteComment(int commentId) async {
    var result =
    await sl<DeleteCommentUseCase>().call(commentId);

    result.fold(
          (error) => emit(state.copyWith(errorMessage: error)),
          (_) {
        final updatedList = state.comments
            .where((c) => c.id != commentId)
            .toList();

        emit(state.copyWith(comments: updatedList));
      },
    );
  }
}
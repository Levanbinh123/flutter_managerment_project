import 'package:bloc/bloc.dart';
import 'package:flutter_project_managerment/presentaion/issue/bloc/issue_state.dart';

import '../../../domain/issue/dto/assign_user.dart';
import '../../../domain/issue/dto/update_status.dart';
import '../../../domain/issue/usecase/assign_user_to_issue.dart';
import '../../../domain/issue/usecase/create_issue.dart';
import '../../../domain/issue/usecase/delete_issue.dart';
import '../../../domain/issue/usecase/get_issue_by_id.dart';
import '../../../domain/issue/usecase/get_issue_by_project.dart';
import '../../../domain/issue/usecase/update_status.dart';
import '../../../service_locator.dart';

class IssueCubit extends Cubit<IssueState>{
  int? currentProjectId;
  IssueCubit() : super(const IssueState());
  /// Load issues theo project
  Future<void> getIssuesByProject(int projectId) async {
    currentProjectId=projectId;
    emit(state.copyWith(isLoading: true));

    var result = await sl<GetIssueByProjectUseCase>()
        .call(projectId);

    result.fold(
          (error) => emit(state.copyWith(
        isLoading: false,
        errorMessage: error,
      )),
          (data) => emit(state.copyWith(
        isLoading: false,
        issues: data,
      )),
    );
  }

  /// Load issue detail
  Future<void> getIssueById(int issueId) async {
    emit(state.copyWith(isLoading: true));

    var result = await sl<GetIssueByIdUseCase>()
        .call( issueId);

    result.fold(
          (error) => emit(state.copyWith(
        isLoading: false,
        errorMessage: error,
      )),
          (data) => emit(state.copyWith(
        isLoading: false,
        issue: data,
      )),
    );
  }

  /// Create issue
  Future<void> createIssue(Map<String, dynamic> data) async {
    emit(state.copyWith(isLoading: true));

    var result = await sl<CreateIssueUseCase>()
        .call( data);

    result.fold(
          (error) => emit(state.copyWith(
        isLoading: false,
        errorMessage: error,
      )),
          (_)async {
        emit(state.copyWith(isLoading: false));
        await getIssuesByProject(currentProjectId!);

      },
    );
  }

  /// Delete issue
  Future<void> deleteIssue(int issueId) async {
    emit(state.copyWith(isLoading: true));

    var result = await sl<DeleteIssueUseCase>()
        .call( issueId);

    result.fold(
          (error) => emit(state.copyWith(
        isLoading: false,
        errorMessage: error,
      )),
          (_) {
        emit(state.copyWith(isLoading: false));
      },
    );
  }

  /// Update status
  Future<void> updateStatus(int issueId, String status) async {
    emit(state.copyWith(isLoading: true));

    var result = await sl<UpdateIssueStatusUseCase>().call(
     UpdateIssueStatusParams(issueId, status),
    );

    result.fold(
          (error) => emit(state.copyWith(
        isLoading: false,
        errorMessage: error,
      )),
          (_) {
        emit(state.copyWith(isLoading: false));
      },
    );
  }

  /// Assign user
  Future<void> assignUser(int issueId, int userId) async {
    emit(state.copyWith(isLoading: true));

    var result = await sl<AssignUserToIssueUseCase>().call(
      AssignUserParams(issueId, userId),
    );

    result.fold(
          (error) => emit(state.copyWith(
        isLoading: false,
        errorMessage: error,
      )),
          (_) {
        emit(state.copyWith(isLoading: false));
      },
    );
  }

}
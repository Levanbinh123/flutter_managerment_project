import 'package:dartz/dartz.dart';

import '../../../core/usecase/usecase.dart';
import '../../../service_locator.dart';
import '../dto/assign_user.dart';
import '../repositories/issue.dart';

class AssignUserToIssueUseCase
    extends UseCase<Either, AssignUserParams> {
  @override
  Future<Either> call(AssignUserParams? params) async {
    return await sl<IssueRepository>()
        .assignUser(params!.issueId, params.userId);
  }
}
import 'package:dartz/dartz.dart';

import '../../../core/usecase/usecase.dart';
import '../../../service_locator.dart';
import '../dto/update_status.dart';
import '../repositories/issue.dart';

class UpdateIssueStatusUseCase
    extends UseCase<Either, UpdateIssueStatusParams> {
  @override
  Future<Either> call(UpdateIssueStatusParams? params) async {
    return await sl<IssueRepository>()
        .updateIssueStatus(params!.issueId, params.status);
  }
}
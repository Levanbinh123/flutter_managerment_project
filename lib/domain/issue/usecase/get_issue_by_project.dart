import 'package:dartz/dartz.dart';
import 'package:flutter_project_managerment/core/usecase/usecase.dart';
import 'package:flutter_project_managerment/domain/issue/repositories/issue.dart';

import '../../../service_locator.dart';

class GetIssueByProjectUseCase extends UseCase<Either, int> {
  @override
  Future<Either<dynamic, dynamic>> call(int params)async {
    return await sl<IssueRepository>().getIssuesByProject(params!);
  }
  
}
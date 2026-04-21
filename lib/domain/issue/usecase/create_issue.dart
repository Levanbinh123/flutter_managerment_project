import 'package:dartz/dartz.dart';

import '../../../core/usecase/usecase.dart';
import '../../../service_locator.dart';
import '../repositories/issue.dart';

class CreateIssueUseCase extends UseCase<Either, Map<String, dynamic>> {
  @override
  Future<Either> call(Map<String, dynamic>? params) async {
    return await sl<IssueRepository>().createIssue(params!);
  }
}
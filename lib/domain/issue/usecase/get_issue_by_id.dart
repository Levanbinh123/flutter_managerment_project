import 'package:dartz/dartz.dart';
import '../../../core/usecase/usecase.dart';
import '../../../service_locator.dart';
import '../repositories/issue.dart';

class GetIssueByIdUseCase extends UseCase<Either, int> {
  @override
  Future<Either> call(int? params) async {
    return await sl<IssueRepository>().getIssueById(params!);
  }
}
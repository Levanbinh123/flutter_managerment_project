import 'package:dartz/dartz.dart';
import '../../../core/usecase/usecase.dart';
import '../../../service_locator.dart';
import '../../project/repositories/project.dart';

class SearchProjectUseCase extends UseCase<Either, String> {
  @override
  Future<Either> call(String keyword) async {
    return await sl<ProjectRepository>().searchProjects(keyword);
  }
}
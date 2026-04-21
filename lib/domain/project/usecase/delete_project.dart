import 'package:dartz/dartz.dart';
import '../../../core/usecase/usecase.dart';
import '../../../service_locator.dart';
import '../../project/repositories/project.dart';

class DeleteProjectUseCase extends UseCase<Either, int> {
  @override
  Future<Either> call(int id) async {
    return await sl<ProjectRepository>().deleteProject(id);
  }
}
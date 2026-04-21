import 'package:dartz/dartz.dart';
import '../../../core/usecase/usecase.dart';
import '../../../service_locator.dart';
import '../../project/repositories/project.dart';
import '../dto/update_project_params.dart';


class UpdateProjectUseCase extends UseCase<Either, UpdateProjectParams> {
  @override
  Future<Either> call(UpdateProjectParams params) async {
    return await sl<ProjectRepository>().updateProject(
        params.id,
      params.data


    );
  }
}
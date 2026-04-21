import 'package:dartz/dartz.dart';
import 'package:flutter_project_managerment/domain/project/dto/invite_params.dart';
import '../../../core/usecase/usecase.dart';
import '../../../service_locator.dart';
import '../../project/repositories/project.dart';

class InviteUserUseCase extends UseCase<Either, InviteParams> {
  @override
  Future<Either> call(InviteParams params) async {
    return await sl<ProjectRepository>().inviteUser(
      params.email,
      params.projectId,
    );
  }
}


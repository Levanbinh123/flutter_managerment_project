import 'package:dartz/dartz.dart';
import '../../../core/usecase/usecase.dart';
import '../../../service_locator.dart';
import '../../project/repositories/project.dart';

class AcceptInvitationUseCase extends UseCase<Either, String> {
  @override
  Future<Either> call(String token) async {
    return await sl<ProjectRepository>().acceptInvitation(token);
  }
}
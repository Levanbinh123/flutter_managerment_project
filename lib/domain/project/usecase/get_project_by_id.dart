import 'package:dartz/dartz.dart';
import 'package:flutter_project_managerment/core/usecase/usecase.dart';
import 'package:flutter_project_managerment/domain/auth/repositories/auth.dart';
import 'package:flutter_project_managerment/domain/project/repositories/project.dart';

import '../../../service_locator.dart';

  class GetProjectByIdUseCase extends UseCase<Either,dynamic>{
  @override
  Future<Either<dynamic, dynamic>> call(params)async {
    return await sl<ProjectRepository>().getProjectById(params);
  }



}
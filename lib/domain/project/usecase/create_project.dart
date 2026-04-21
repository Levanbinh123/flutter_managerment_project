import 'package:dartz/dartz.dart';
import 'package:flutter_project_managerment/core/usecase/usecase.dart';
import 'package:flutter_project_managerment/domain/project/dto/create_project_params.dart';
import 'package:flutter_project_managerment/domain/project/repositories/project.dart';

import '../../../service_locator.dart';

class CreateProjectUseCase extends UseCase<Either,CreateProjectsParams>{
  @override
  Future<Either<dynamic, dynamic>> call(CreateProjectsParams? params) {
   return sl<ProjectRepository>().createProject(params!);
  }
  
}
import 'package:dartz/dartz.dart';
import 'package:flutter_project_managerment/data/project/model/project_model.dart';
import 'package:flutter_project_managerment/data/project/repository/project.dart';
import 'package:flutter_project_managerment/domain/project/dto/get_project_params.dart';
import 'package:flutter_project_managerment/domain/project/repositories/project.dart';

import '../../../core/usecase/usecase.dart';
import '../../../service_locator.dart';
class GetProjectsUseCase extends UseCase<Either,GetProjectsParams>{
  @override
  Future<Either<dynamic, dynamic>> call(GetProjectsParams? params) async{
    print("🔥 GET PROJECTS CALLED");
    return await sl<ProjectRepository>().getProjects(
      category: params?.category??"",
      tag: params?.tag??""
    );

  }

  

}
import 'package:dartz/dartz.dart';
import 'package:flutter_project_managerment/core/usecase/usecase.dart';
import 'package:flutter_project_managerment/data/auth/model/login_request.dart';
import 'package:flutter_project_managerment/data/auth/model/register_request.dart';
import 'package:flutter_project_managerment/domain/auth/repositories/auth.dart';

import '../../../service_locator.dart';

class SigninUseCase extends UseCase<Either,LoginRequest>{
  @override
  Future<Either<dynamic, dynamic>> call(LoginRequest? params) async{
    return await sl<AuthRepository>().signin(params!);
  }
  
}
import 'package:dartz/dartz.dart';
import 'package:flutter_project_managerment/core/usecase/usecase.dart';
import 'package:flutter_project_managerment/data/auth/model/login_request.dart';
import 'package:flutter_project_managerment/data/auth/model/register_request.dart';
import 'package:flutter_project_managerment/domain/auth/repositories/auth.dart';
import 'package:flutter_project_managerment/service_locator.dart';

class SignupUseCase extends UseCase<Either,RegsterRequest>{
  @override
  Future<Either> call(RegsterRequest? params)async {
    return await sl<AuthRepository>().signup(params!);
  }
  
}
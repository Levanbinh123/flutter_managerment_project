import 'package:dartz/dartz.dart';
import 'package:flutter_project_managerment/data/auth/model/login_request.dart';
import 'package:flutter_project_managerment/data/auth/model/register_request.dart';
import 'package:flutter_project_managerment/data/auth/source/auth_service.dart';
import 'package:flutter_project_managerment/domain/auth/repositories/auth.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../service_locator.dart';

class AuthRepositoryImpl extends AuthRepository{
  @override
  Future<bool> isLoggedIn()async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('jwt');
    return token != null && token.isNotEmpty;
  }

  @override
  Future<Either<dynamic, dynamic>> signin(LoginRequest req) async{
    final result = await sl<AuthService>().signin(req);

    return await result.fold(
          (error) async => Left(error),

          (data) async {
            if(data.token.isEmpty){
              return Left("Token khong hop le");
            }
        await _saveToken(data.token);
        return Right(data);
      },
    );
  }

  @override
  Future<Either<dynamic, dynamic>> signup(RegsterRequest req) async{
    final result=await sl<AuthService>().signup(req);
    return await result.fold((error)async=>Left(error),
          (data) async {
        await _saveToken(data.token);
        return Right(data);
      },);
  }




  Future<void> _saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('jwt', token);
  }


}
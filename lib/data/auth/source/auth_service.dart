import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter_project_managerment/core/constants/api_url.dart';
import 'package:flutter_project_managerment/core/network/dio_client.dart';
import 'package:flutter_project_managerment/data/auth/model/auth_response_model.dart';
import 'package:flutter_project_managerment/data/auth/model/login_request.dart';
import 'package:flutter_project_managerment/data/auth/model/register_request.dart';

import '../../../service_locator.dart';

abstract class AuthService {
  Future<Either<String, AuthResponseModel>> signup(RegsterRequest req);
  Future<Either<String, AuthResponseModel>>signin(LoginRequest req);
}
class AuthApiServiceImpl extends AuthService{
  @override
  Future<Either<String, AuthResponseModel>> signin(LoginRequest req) async{
   try{
     final response=await sl<DioClient>().post(
       ApiUrl.login,
       data: req.toMap()
     );
     final model=AuthResponseModel.fromJson(response.data);
     return Right(model);
   }on DioException catch (e){
     return Left(_handleError(e));
   }
  }

  @override
  Future<Either<String, AuthResponseModel>> signup(RegsterRequest req)async {
    try {
      final response = await sl<DioClient>().post(
        ApiUrl.register,
        data: req.toMap(),
      );

      final model = AuthResponseModel.fromJson(response.data);

      return Right(model);

    } on DioException catch (e) {
      return Left(_handleError(e));
    }
  }
  String _handleError(DioException e) {
    if (e.response != null) {
      final data = e.response!.data;

      if (data is Map && data.containsKey('message')) {
        return data['message'].toString();
      }

      return data.toString();
    }

    return "Không có kết nối mạng";
  }
  
}
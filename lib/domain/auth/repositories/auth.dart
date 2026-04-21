import 'package:dartz/dartz.dart';
import 'package:flutter_project_managerment/data/auth/model/login_request.dart';
import 'package:flutter_project_managerment/data/auth/model/register_request.dart';
abstract class AuthRepository{
  Future<Either> signup(RegsterRequest req);
  Future<Either> signin(LoginRequest req);
  Future<bool> isLoggedIn();
}
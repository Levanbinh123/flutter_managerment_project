import 'package:bloc/bloc.dart';
import 'package:flutter_project_managerment/presentaion/splash/bloc/splash_state.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'auth_notifier.dart';


class SplashCubit extends Cubit<SplashState>{
  SplashCubit():super(DisplaySplash());
  void appStated()async{
    await Future.delayed(Duration(seconds: 3));
    final prefs=await SharedPreferences.getInstance();
    final token=prefs.getString('jwt');
    print("Token check=$token");
    if(token!=null&&!JwtDecoder.isExpired(token)){
      authNotifier.login();
    }
    else{
      await prefs.remove('jwt');
      authNotifier.logout();
    }
  }
}
import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_project_managerment/data/auth/model/login_request.dart';
import 'package:flutter_project_managerment/data/auth/model/register_request.dart';
import 'package:flutter_project_managerment/presentaion/atuh/component/AppButton.dart';
import 'package:flutter_project_managerment/presentaion/atuh/signup.dart';
import 'package:flutter_project_managerment/presentaion/project/pages/project_page.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../common/helper/navigation/app_navigation.dart';
import '../../common/message/display_message.dart';
import '../../domain/auth/usecase/signin.dart';
import '../../service_locator.dart';
import '../splash/bloc/auth_notifier.dart';

class Sigin extends StatelessWidget {
  Sigin({super.key});
  final TextEditingController _emailCon=TextEditingController();
  final TextEditingController _passwordCon=TextEditingController();

// Sử dụng ValueNotifier để quản lý trạng thái Loading mà không cần setState
  final ValueNotifier<bool> _isLoadingNotifier = ValueNotifier<bool>(false);
  final ValueNotifier<bool> _obscureNotifier = ValueNotifier<bool>(true);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          minimum: EdgeInsets.only(top: 100,right: 16,left: 16),
          child:
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              _siginText(),
              const SizedBox(height: 30,),
              _emailFiled(),
              const SizedBox(height: 20,),
              _passwordField(),
              const SizedBox(height: 60,),
              _signinButton(context),
              const SizedBox(height: 10,),
              _sigupText(context)



            ],
          )),
    );

  }
  Widget _siginText(){
    return Text(
      'Sign In',
      style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 24
      ),
    );
  }
  Widget _emailFiled(){
    return TextField(
      controller: _emailCon,
      decoration: InputDecoration(
          hintText: 'Email'
      ),
    );
  }

  Widget _passwordField() {
    return ValueListenableBuilder<bool>(
      valueListenable: _obscureNotifier,
      builder: (context, obscure, child) {
        return TextField(
          controller: _passwordCon,
          obscureText: obscure,
          decoration: InputDecoration(
            hintText: 'Password',
            suffixIcon: IconButton(
              icon: Icon(
                obscure ? Icons.visibility : Icons.visibility_off,
              ),
              onPressed: () {
                _obscureNotifier.value = !obscure;
              },
            ),
          ),
        );
      },
    );
  }

  Widget _signinButton(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: _isLoadingNotifier,
      builder: (context, isLoading, child) {
        return AppButton(
          text: 'Sign In',
          isLoading: isLoading,
          color: Colors.deepPurple,
          onPressed: () async {
            _isLoadingNotifier.value = true;
            final result = await sl<SigninUseCase>().call(
              LoginRequest(
                email: _emailCon.text,
                password: _passwordCon.text,
              ),
            );

            _isLoadingNotifier.value = false;

            result.fold(
                  (error) {
                DisplayMessage.errorMessage(error, context);
              },
                  (success) async {

                    final prefs = await SharedPreferences.getInstance();

                    // 1. Dùng await chắc chắn để lưu token
                    bool isSaved = await prefs.setString('jwt', success.token);
                    print("TOKEN SAVED: $isSaved");

                    if (isSaved) {
                      // 2. Cập nhật trạng thái Login
                      authNotifier.login();
                      await Future.delayed(Duration.zero);

                      if (context.mounted) {
                        context.go("/projects");
                      }
                    }

              },
            );
          },
        );
      },
    );
  }
  Widget _sigupText(BuildContext context){
    return Text.rich(
        TextSpan(
            children: [
              const TextSpan(
                  text: "Don't you have account ?"
              ),
              TextSpan(
                  text: 'Sign Up',
                  style: TextStyle(
                      color: Colors.blue
                  ),
                  recognizer: TapGestureRecognizer()..onTap=(){

                    AppNavigation.push(context, SignupPage());
                  }
              )
            ]
        )
    );
  }
}
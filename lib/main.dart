import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_project_managerment/app_router.dart';
import 'package:flutter_project_managerment/presentaion/chat/bloc/chat_cubit.dart';
import 'package:flutter_project_managerment/presentaion/comment/bloc/comment_cubit.dart';
import 'package:flutter_project_managerment/presentaion/issue/bloc/issue_cubit.dart';
import 'package:flutter_project_managerment/presentaion/project/bloc/project_cubit.dart';
import 'package:flutter_project_managerment/presentaion/splash/bloc/auth_notifier.dart';
import 'package:flutter_project_managerment/presentaion/splash/bloc/splash_cubit.dart';
import 'package:flutter_project_managerment/service_locator.dart';
import 'package:flutter_web_plugins/url_strategy.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import 'package:shared_preferences/shared_preferences.dart';
void main()async {
  WidgetsFlutterBinding.ensureInitialized();
  usePathUrlStrategy();
  final prefs = await SharedPreferences.getInstance();
  final token = prefs.getString('jwt');

  if (token != null && !JwtDecoder.isExpired(token)) {
    authNotifier.login();
    Future.microtask(() {
      authNotifier.refresh();
    });
  } else {
    authNotifier.logout();
    if (token != null) await prefs.remove('jwt');
  }

  SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
          statusBarColor:Colors.transparent
      )
  );
  setupServiceLocator();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {

  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {

    return ListenableBuilder(
      listenable: authNotifier,
      builder: (context, child) {
        return MultiBlocProvider(
          providers: [
            BlocProvider(create: (_) => SplashCubit()..appStated()),
            BlocProvider(create: (_) => ProjectCubit()),
            BlocProvider(create: (_) => ChatCubit()),
            BlocProvider(create: (_)=>IssueCubit()),
            BlocProvider(create: (_)=>CommentCubit())
          ],
          child: MaterialApp.router(
            // Key này thay đổi sẽ ép Flutter render lại toàn bộ router
            key: ValueKey(authNotifier.isLoggedIn),
            debugShowCheckedModeBanner: false,
            routerConfig: router,
          ),
        );
      },
    );
  }
}

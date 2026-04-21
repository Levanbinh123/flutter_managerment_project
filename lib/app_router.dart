
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_project_managerment/presentaion/atuh/signin.dart';
import 'package:flutter_project_managerment/presentaion/atuh/signup.dart';
import 'package:flutter_project_managerment/presentaion/home/pages/home_page.dart';
import 'package:flutter_project_managerment/presentaion/issue/pages/issue_detail_page.dart';
import 'package:flutter_project_managerment/presentaion/project/bloc/project_cubit.dart';
import 'package:flutter_project_managerment/presentaion/project/pages/enter_token_page.dart';
import 'package:flutter_project_managerment/presentaion/project/pages/project_detail_page.dart';
import 'package:flutter_project_managerment/presentaion/splash/bloc/auth_notifier.dart';
import 'package:flutter_project_managerment/presentaion/splash/pages/Splash.dart';
import 'package:go_router/go_router.dart';
import '../presentaion/project/pages/project_page.dart';


final GoRouter router = GoRouter(
  initialLocation: "/",
  refreshListenable: authNotifier,
  debugLogDiagnostics: true,

  redirect: (context, state) {
    final loggedIn = authNotifier.isLoggedIn;
    final path = state.uri.path;

    final isAuthRoute = path == "/login" || path == "/signup";
    final isSplash = path == "/";

    print("Router check - LoggedIn: $loggedIn, Path: $path");

    // 1. Splash luôn được phép
    if (isSplash) {
      return loggedIn ? "/home" : "/login";
    }

    // 2. Chưa login → chỉ được login/signup
    if (!loggedIn) {
      return isAuthRoute ? null : "/login";
    }

    // 3. Đã login → không được vào login/signup
    if (loggedIn && isAuthRoute) {
      return "/projects";
    }

    return null;
  },

  routes: [
    GoRoute(
      path: "/enter-token",
      builder: (context, state) => const EnterTokenPage(),
    ),
    GoRoute(
      path: "/",
      builder: (context, state) => const Splash(),
    ),


    GoRoute(
      path: "/login",
      builder: (context, state) => Sigin(),
    ),

    GoRoute(
      path: "/signup",
      builder: (context, state) => SignupPage(),
    ),

    GoRoute(
      path: "/projects",
      builder: (context, state) {
        return BlocProvider(
          create: (_) => ProjectCubit()..getProjects(),
          child: const ProjectPage(),
        );
      },
    ),

    GoRoute(
      path: "/project/:id",
      builder: (context, state) {
        final id = int.parse(state.pathParameters['id']!);
        return ProjectDetailPage(projectId: id);
      },
    ),

    GoRoute(
      path: "/issue/:id",
      builder: (context, state) {
        final issue = Map<String, dynamic>.from(state.extra as Map);
        return IssueDetailPage( issue: issue,);
      },
    ),
    GoRoute(path: "/home",
    builder: (context,state)=>const HomePage()
    )
  ],
);
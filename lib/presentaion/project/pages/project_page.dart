  import 'package:flutter/cupertino.dart';
  import 'package:flutter/material.dart';
  import 'package:flutter_bloc/flutter_bloc.dart';
  import 'package:flutter_project_managerment/common/helper/navigation/app_navigation.dart';
  import 'package:flutter_project_managerment/presentaion/atuh/signin.dart';
  import 'package:flutter_project_managerment/presentaion/project/widgets/create_project_button.dart';
  import 'package:flutter_project_managerment/presentaion/project/widgets/filter_panel.dart';
  import 'package:flutter_project_managerment/presentaion/project/widgets/project_content.dart';
import 'package:go_router/go_router.dart';
  import 'package:shared_preferences/shared_preferences.dart';

  import '../../../common/util/responsive_util.dart';
import '../../splash/bloc/auth_notifier.dart';

  class ProjectPage extends StatelessWidget {
    const ProjectPage({super.key});

    @override
    Widget build(BuildContext context) {
      return const _ProjectView();
    }
  }
  class _ProjectView extends StatelessWidget {
    const _ProjectView();



    @override
    Widget build(BuildContext context) {
      return Scaffold(
        backgroundColor: Colors.grey[100],
        drawer: ResponsiveUtil.isMobile(context)
            ? Drawer(
          child: Container(
            color: Colors.grey[100],
            child: const SafeArea(
              child: FilterPanel(),
            ),
          ),
        )
            : null,
        appBar: AppBar(

          leading: ResponsiveUtil.isMobile(context)
              ? Builder(
            builder: (context) => IconButton(
              icon: const Icon(Icons.menu, color: Colors.black),
              onPressed: () => Scaffold.of(context).openDrawer(),
            ),
          )
              : IconButton(onPressed: (){
                context.pop();
          }, icon: const Icon(Icons.arrow_back,color: Colors.black,)),
          foregroundColor: Colors.transparent,

          elevation: 0,
          backgroundColor: Colors.grey[100],
          title: const Text(
            "Projects Management",
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
          actions: [
            IconButton(onPressed: (){
              GoRouter.of(context).go("/home");
            }, icon: const Icon(Icons.home, color: Colors.black,)),
            const SizedBox(width: 15,),
            CreateProjectButton(),
            const SizedBox(width: 10,),


          ],
        ),


        body: ResponsiveUtil.isMobile(context)?  ProjectContent():Row(
          children: [
            Container(
              width: 280,
              color: Colors.grey[100],
              child: const FilterPanel(),
            ),
            Expanded(child: ProjectContent()),
            ElevatedButton(
              onPressed: () {
                context.go("/enter-token");
              },
              child: const Text("Nhập mã mời"),
            )
          ],
        )

      );

    }


  }





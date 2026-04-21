import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_project_managerment/common/util/responsive_util.dart';
import 'package:flutter_project_managerment/presentaion/chat/pages/chat_boc.dart';
import 'package:flutter_project_managerment/presentaion/project/widgets/detail_page_left_content.dart';
import 'package:go_router/go_router.dart';
import '../../../common/helper/auth/auth_helper.dart';
import '../../../common/util/responsive_dialog.dart';
import '../bloc/project_cubit.dart';
import '../bloc/project_state.dart';

class ProjectDetailPage extends StatefulWidget {
  final int projectId;

  const ProjectDetailPage({super.key, required this.projectId});

  @override
  State<ProjectDetailPage> createState() => _ProjectDetailPageState();
}
class _ProjectDetailPageState extends State<ProjectDetailPage> {
    int? senderId;
  @override
  void initState() {
    super.initState();
    // gọi API load detail
    context.read<ProjectCubit>().getProjectById(widget.projectId);
    loadUser();
  }
    Future<void> loadUser() async {
      final id = await AuthHelper.getUserId();

      setState(() {
        senderId = id;
      });
    }

  @override
  Widget build(BuildContext context) {
    final isMobile=ResponsiveUtil.isMobile(context);
    if (senderId == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }
    return Scaffold(
      appBar: AppBar(
        backgroundColor:Colors.grey[100],
        title:  Text("Project Detail",style: TextStyle(color: Colors.grey[900]),),
        leading: IconButton(onPressed: (){
          context.go("/projects");
        }, icon:  Icon(Icons.arrow_back,color: Colors.grey[900],)),
      ),
      body: BlocBuilder<ProjectCubit, ProjectState>(
        builder: (context,state){
          if(state is ProjectLoading){
            return const Center(child: CircularProgressIndicator(),);
          }
          if(state is ProjectDetailLoaded){
            final project=state.project;
            final ownerId = project['owner']['id'];
            if(isMobile){
              return Column(
                children: [
                  Expanded(
                    child: DetailPageLeftContent(
                      project: project,
                      currentUserId: senderId!,
                      ownerId: ownerId,

                    ),
                  ),
                  SafeArea(
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: ElevatedButton(
                        onPressed: () {
                          ResponsiveDialog.show(
                            context: context,
                            child: ChatBox(projectId: widget.projectId, senderId: senderId!,),
                          );
                        },
                        child: const Text("Open Chat"),
                      ),
                    ),
                  )
                ],
              );
            }
            return Row(
              children: [
                Expanded(
                flex: 7,
                child: DetailPageLeftContent(
                  currentUserId: senderId!,
                  ownerId: ownerId,
                  project: project,)),
                Expanded(
                    flex: 3,
                    child: ChatBox(projectId: widget.projectId, senderId: senderId!,))
              ],
            );
          }
          return SizedBox();
        },
      ),
    );
  }
}
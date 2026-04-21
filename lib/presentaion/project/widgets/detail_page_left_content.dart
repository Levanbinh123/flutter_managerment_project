  import 'package:flutter/cupertino.dart';
  import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_project_managerment/presentaion/issue/pages/task_wiget.dart';
import 'package:flutter_project_managerment/presentaion/project/bloc/project_cubit.dart';
  class DetailPageLeftContent extends StatelessWidget {
    final Map<String, dynamic> project;
    final int currentUserId;
    final int ownerId;
    const DetailPageLeftContent({super.key, required this.project, required this.currentUserId, required this.ownerId});
void _showInviteDialog(BuildContext context){
  final TextEditingController emailController=TextEditingController();
  showDialog(context: context,
      builder: (_){
    return AlertDialog(
      title: const Text("Invite Member"),
      content: TextField(
        controller: emailController,
        decoration: const InputDecoration(
          hintText: "Enter email"
        ),
      ),
      actions: [
        TextButton(onPressed: ()=>Navigator.pop(context),
            child: const Text("Cancel")),
        ElevatedButton(onPressed: (){
          final email=emailController.text.trim();
          if(email.isNotEmpty){
            context.read<ProjectCubit>().inviteUser(email: email, projectId: project['id']);
          }
          Navigator.pop(context);
        }, child: const Text("Invite"))
      ],
    );
      });
}
    @override
    Widget build(BuildContext context) {
      final team = (project['team'] ?? []) as List;
      String getInitials(String name) {
        if (name.trim().isEmpty) return "?"; // Trả về dấu hỏi nếu tên rỗng
        final parts = name.trim().split(" ");
        // Loại bỏ các phần tử rỗng nếu có nhiều dấu cách thừa
        final filteredParts = parts.where((p) => p.isNotEmpty).toList();
        if (filteredParts.isEmpty) return "?";

        if (filteredParts.length == 1) {
          return filteredParts[0][0].toUpperCase();
        }
        // Lấy chữ cái đầu của từ thứ nhất và từ thứ hai
        return (filteredParts[0][0] + filteredParts[1][0]).toUpperCase();
      }
        return Align(
          alignment: Alignment.topLeft,
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20,),
                Text(
                  project['name']??'',
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold
                  ),
                ),
                const SizedBox(height: 8,),
                Text(project['description']??''),
                const SizedBox(height: 8,),
                Row(
                  children: [
                    const Text("Project Lead: "),
                    Expanded(
                      child: Text(
                        project['owner']['fullName'] ?? '',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                        overflow: TextOverflow.ellipsis,
                      ),
                    )
                  ],
                ),
                const SizedBox(height: 8,),
          
              Row(
                children: [
                  const Text("Member"),
                  const SizedBox(width: 10),
                  ...team.map((member) {
                    final name = member['fullName']??'';
                    final initials = getInitials(name);
                    return Container(
                      margin: const EdgeInsets.only(right: 8),
                      child: CircleAvatar(
                        radius: 16,
                        backgroundColor: Colors.blue,
                        child: Text(
                          initials,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                  GestureDetector(
                    onTap: (){
                      _showInviteDialog(context);
                    },
                    child: Container(
                      margin: const EdgeInsets.only(left: 4),
                      child: const CircleAvatar(
                        radius: 16,
                        backgroundColor: Colors.grey,
                        child: Icon(Icons.add,size: 18,color: Colors.white,),
                      ),
                    ),
                  )
                ],
              )
            ,
            const SizedBox(height: 10,),
                Row(
                  children: [
                    Text("Category: "),
                    Text(project['category']??''),
                  ],
                ),
                const SizedBox(height: 8,),
                Text("Status"),
                const SizedBox(height: 20,),
                TaskWiget(projectId: project['id'],team: team,
                  currentUserId: currentUserId,
                  ownerId: ownerId,
                )
              ],
            ),
          ),
        );
    }
  }

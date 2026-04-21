import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_project_managerment/common/helper/navigation/app_navigation.dart';
import 'package:flutter_project_managerment/presentaion/project/bloc/project_cubit.dart';
import 'package:flutter_project_managerment/presentaion/project/pages/project_detail_page.dart';
import 'package:go_router/go_router.dart';

import '../pages/update_project_page.dart';

class ProjectCard extends StatelessWidget {
  final dynamic project;

  const ProjectCard(this.project);

  @override
  Widget build(BuildContext context) {
    final List tags=project['tags']??[];
    final String? category=project['category'];
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: (){
        context.go("/project/${project['id']}");
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              blurRadius: 10,
              color: Colors.black.withOpacity(0.05),
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey[800],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(Icons.folder, color: Colors.grey[200]),
            ),
      
            const SizedBox(width: 16),
      
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    project['name'] ?? '',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    project['description'] ?? '',
                    style: TextStyle(color: Colors.grey[600]),
                  ),
                  const SizedBox(height: 6,),
                  if(category!=null)
                    Row(
                      children: [
                        const Icon(Icons.category, size: 14,color: Colors.grey,),
                        const SizedBox(width: 4,),
                        Text(
                          category,
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.grey
                          ),
                        )
                      ],
                    ),
                  const SizedBox(height: 8,),
                  if(tags.isNotEmpty)
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: tags.map<Widget>((tag){
                        return Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4
                          ),
                          decoration: BoxDecoration(
                            color: Colors.blue.shade50,
                            borderRadius: BorderRadius.circular(8)
                          ),
                          child: Text(
                            tags.toString(),
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.blue.shade700,
                              fontWeight: FontWeight.w500
                            ),
                          ),
                        );
                      }).toList()
      
                    )
                ]
              ),
            ),
      
            PopupMenuButton(
                icon: const Icon(Icons.more_vert,size: 20,),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)
                ),
      
                itemBuilder:(context)=>[
                  PopupMenuItem(child:
                  Row(children: [
                    TextButton(
                        onPressed:()=> Navigator.push(
                          context,
                          MaterialPageRoute(
      
                            builder: (_)=>BlocProvider.value(value: context.read<ProjectCubit>(),
                            child: UpdateProjectPage(project: project),
                            )
                          ),
                        ),
                        child: const Icon(Icons.edit))
                    
                  ],)),
      
                  PopupMenuItem(child: Row(children: [
                    IconButton(onPressed: ()=>_confirmDelete(context, project),
                        icon: const Icon(Icons.delete))
                  ],))
                ] )
          ],
        ),
      ),
    );
  }
  void _confirmDelete(BuildContext context, dynamic project){
    showDialog(context: context,
        builder: (_)=>AlertDialog(
          title: const Text("Delete Project"),
          content: Text(    "Are you sure you want to delete \"${project['name']}\"?",),
          actions: [
              TextButton(onPressed: ()=>Navigator.pop(context),
                  child: const Text("Cancel")),
            TextButton(onPressed: (){
              Navigator.pop(context);
              context.read<ProjectCubit>().deleteProject(project['id']);
            }, child: Text("Delete",style: TextStyle(color: Colors.red),))
          ],
        ));
  }
}
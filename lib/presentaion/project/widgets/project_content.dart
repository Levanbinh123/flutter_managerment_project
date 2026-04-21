import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_project_managerment/presentaion/project/widgets/project_card.dart';

import '../bloc/project_cubit.dart';
import '../bloc/project_state.dart';

class ProjectContent extends StatelessWidget {
  Timer? _debounce;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 20),

        // SEARCH BAR
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),

          child: TextField(

            onChanged: (value){
            if(_debounce?.isActive??false)_debounce!.cancel();
            _debounce=Timer(const Duration(milliseconds: 500), (){
              if(value.isEmpty){
                context.read<ProjectCubit>().getProjects();
              }else{
                context.read<ProjectCubit>().searchProjects(value);
              }
            });
            },
            decoration: InputDecoration(
              hintText: "search project...",
              prefixIcon: const Icon(Icons.search),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ),

        const SizedBox(height: 20),

        // LIST
        Expanded(
          child: BlocBuilder<ProjectCubit, ProjectState>(
            builder: (context, state) {
              if (state is ProjectLoading) {
                return const Center(child: CircularProgressIndicator());
              }

              if (state is ProjectLoaded) {
                final projects = state.data as List;

                return ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: projects.length,
                  itemBuilder: (context, index) {
                    final project = projects[index];
                    return ProjectCard(project);
                  },
                );
              }

              return const SizedBox();
            },
          ),
        ),
      ],
    );
  }
}
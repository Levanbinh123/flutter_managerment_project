import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/project_cubit.dart';
import '../pages/create_project_page.dart';

class CreateProjectButton extends StatelessWidget {
  const CreateProjectButton({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(10),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => BlocProvider.value(
              value: context.read<ProjectCubit>(),
              child: const CreateProjectPage(),
            ),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(right: 12),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.grey[300] ,
          borderRadius: BorderRadius.circular(10),
        ),
        child: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.add,
              color: Colors.black, //  fix
              size: 18,
            ),
            SizedBox(width: 6),
            Text(
              "Create project",
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: Colors.black, //  fix
              ),
            ),
          ],
        ),
      ),
    );
  }
}
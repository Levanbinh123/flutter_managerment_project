import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../bloc/project_cubit.dart';
import '../bloc/project_state.dart';

class EnterTokenPage extends StatefulWidget {
  const EnterTokenPage({super.key});

  @override
  State<EnterTokenPage> createState() => _EnterTokenPageState();
}

class _EnterTokenPageState extends State<EnterTokenPage> {
  final TextEditingController _tokenController = TextEditingController();
  String? error;

  void _submit() {

    final token = _tokenController.text.trim();

    if (token.isEmpty) {
      setState(() => error = "Vui lòng nhập token");
      return;
    }
    print("submited token");

    context.read<ProjectCubit>().acceptInvitation(token);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Nhập mã mời")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: _tokenController,
              decoration: InputDecoration(
                labelText: "Invitation Token",
                errorText: error,
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _submit,
              child: const Text("Tham gia project"),
            ),

            const SizedBox(height: 20),

            BlocConsumer<ProjectCubit, ProjectState>(
              listener: (context, state) {
                if (state is ProjectJoined) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Join thành công!")),
                  );
                  context.go("/project/${state.projectId}");
                }
                if (state is ProjectError) {
                  setState(() {
                    error = state.message;
                  });
                }
              },
              builder: (context, state) {
                if (state is ProjectLoading) {
                  return const CircularProgressIndicator();
                }
                return const SizedBox();
              },
            )
          ],
        ),
      ),
    );
  }
}
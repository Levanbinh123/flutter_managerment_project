import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/issue_cubit.dart';
import '../bloc/issue_state.dart';
import '../widgets/task_collum_project_detail_page.dart';

class TaskWiget extends StatefulWidget {
  final int projectId;
  final List<dynamic> team;
  final int currentUserId;
  final int ownerId;

  const TaskWiget({super.key, required this.projectId, required this.team,
    required this.currentUserId,
    required this.ownerId

  });

  @override
  State<TaskWiget> createState() => _TaskWigetState();
}

class _TaskWigetState extends State<TaskWiget> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    context.read<IssueCubit>().getIssuesByProject(widget.projectId);
  }
  @override
  Widget build(BuildContext context) {
    return  Padding(
          padding: const EdgeInsets.all(12),
          child: BlocBuilder<IssueCubit, IssueState>(
            builder: (context, state) {
              if (state.isLoading) {
                return const Center(child: CircularProgressIndicator());
              }

              if (state.errorMessage != null) {
                return Center(child: Text(state.errorMessage!));
              }

              final open = state.issues
                  .where((e) => e['status'] == "OPEN")
                  .toList();
              final inProgress = state.issues
                  .where((e) => e['status'] == "IN_PROGRESS")
                  .toList();
              final done = state.issues
                  .where((e) => e['status'] == "DONE")
                  .toList();

              return SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Column(
                  children: [

                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: 300,
                          width: 300,
                          child: TaskCollumProjectDetailPage(
                            title: "Open",
                            issues: open,
                            projectId: widget.projectId,
                            team: widget.team,
                            currentUserId: widget.currentUserId,
                            ownerId: widget.ownerId,
                          ),
                        ),
                        const SizedBox(width: 10),

                        SizedBox(
                          height: 300,
                          width: 300,
                          child: TaskCollumProjectDetailPage(
                            title: "In Progress",
                            issues: inProgress,
                            projectId: widget.projectId,
                            team: widget.team,
                            currentUserId: widget.currentUserId,
                            ownerId: widget.ownerId,
                          ),
                        ),
                        const SizedBox(width: 10),

                        SizedBox(
                          height: 300,
                          width: 300,
                          child: TaskCollumProjectDetailPage(
                            title: "Done",
                            issues: done,
                            projectId: widget.projectId,
                            team: widget.team,
                            currentUserId: widget.currentUserId,
                            ownerId: widget.ownerId,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          ),
    );
  }
}
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../bloc/issue_cubit.dart';

class TaskCollumProjectDetailPage extends StatelessWidget {
  final String title;
  final List<dynamic> issues;
  final int projectId;
  final List<dynamic>team;
  final int currentUserId;
  final ownerId;

  const TaskCollumProjectDetailPage({
    super.key,
    required this.title,
    required this.issues,
    required this.projectId,
    required this.team,
    required this.currentUserId,
    required this.ownerId
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),

          ElevatedButton.icon(
            onPressed: currentUserId == ownerId
                ? () => _showCreateIssueDialog(context, projectId)
                : null,
            icon: const Icon(Icons.add),
            label: const Text("Create Issue"),
          ),

          const SizedBox(height: 10),

          Expanded(
            child: ListView.builder(
              itemCount: issues.length,
              itemBuilder: (_, index) {
                final issue = issues[index];

                return Card(
                  child: ListTile(
                    trailing: PopupMenuButton<String>(
                      onSelected: (value)async{
                        if(value=="assign"){
                          _showAssignDialog(context,issue['id'],team);
                        }
                        if(value=="delete"){
                         final confirm=await showDialog(
                             context: context,
                             builder: (_)=>AlertDialog(
                               title: const Text("Confirm"),
                               content: const Text("Delete this issue ?"),
                               actions: [
                                 TextButton(onPressed: ()=>Navigator.pop(context,false),
                                     child: const Text("Cancel")),
                                 ElevatedButton(onPressed: ()=>Navigator.pop(context,true),
                                     child: Text("Delete"))
                               ],
                             ));
                         if(confirm==true){
                           await context.read<IssueCubit>().deleteIssue(issue['id']);
                         }
                        }
                      },
                        itemBuilder: (context)=>[
                          const PopupMenuItem(
                              value: "delete",
                              child: Text("Delete")),
                          const PopupMenuItem(
                              value: "assign",
                              child: Text("Assign User"))
                        ]),
                    onTap: (){
                      context.push(
                        "/issue/${issue['id']}",
                        extra: issue,
                      );
                    },
                    title: Text(issue['title'] ?? ""),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(issue['description'] ?? ""),
                        const SizedBox(height: 5),

                        ///  Priority badge
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: _getPriorityColor(issue['priority']),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            issue['priority'] ?? "",
                            style: const TextStyle(color: Colors.white),
                          ),
                        ),
                        const SizedBox(height: 6,),

                        ///  ASSIGNEE DISPLAY
                        if (issue['assigneeId'] != null)
                          Row(
                            children: [
                              const Icon(Icons.person, size: 16),
                              const SizedBox(width: 4),
                              Text(
                                issue['assigneeName'] ?? "Unknown",
                                style: const TextStyle(
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          )
                        else
                          const Text(
                            "Unassigned",
                            style: TextStyle(color: Colors.grey),
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),
          )
        ],
      ),
    );
  }

  ///  màu priority
  Color _getPriorityColor(String? priority) {
    switch (priority) {
      case "HIGH":
        return Colors.red;
      case "MEDIUM":
        return Colors.orange;
      default:
        return Colors.green;
    }
  }
}

///  DIALOG CREATE ISSUE
void _showCreateIssueDialog(BuildContext context, int projectId) {
  final titleController = TextEditingController();
  final descController = TextEditingController();

  String priority = "MEDIUM";
  String status = "OPEN";
  DateTime? selectedDate;

  showDialog(
    context: context,
    builder: (_) {
      return StatefulBuilder(
        builder: (context, setState) {
          return AlertDialog(
            title: const Text("Create Issue"),
            content: SingleChildScrollView(
              child: Column(
                children: [
                  TextField(
                    controller: titleController,
                    decoration: const InputDecoration(labelText: "Title"),
                  ),

                  TextField(
                    controller: descController,
                    decoration:
                    const InputDecoration(labelText: "Description"),
                  ),

                  const SizedBox(height: 10),

                  /// PRIORITY
                  DropdownButtonFormField<String>(
                    value: priority,
                    decoration:
                    const InputDecoration(labelText: "Priority"),
                    items: ["LOW", "MEDIUM", "HIGH"]
                        .map((e) =>
                        DropdownMenuItem(value: e, child: Text(e)))
                        .toList(),
                    onChanged: (value) =>
                        setState(() => priority = value!),
                  ),

                  const SizedBox(height: 10),
                  const SizedBox(height: 10),

                  /// DATE
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          selectedDate == null
                              ? "Select due date"
                              : selectedDate
                              .toString()
                              .split(" ")[0],
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.calendar_today),
                        onPressed: () async {
                          final picked = await showDatePicker(
                            context: context,
                            initialDate: DateTime.now(),
                            firstDate: DateTime(2020),
                            lastDate: DateTime(2100),
                          );

                          if (picked != null) {
                            setState(() => selectedDate = picked);
                          }
                        },
                      )
                    ],
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Cancel"),
              ),

              ElevatedButton(
                onPressed: () async {
                  final cubit = context.read<IssueCubit>();

                  final data = {
                    "title": titleController.text,
                    "description": descController.text,
                    "priority": priority,
                    "dueDate": selectedDate
                        ?.toIso8601String()
                        .split("T")[0],
                    "projectId": projectId,
                  };

                  await cubit.createIssue(data);

                  Navigator.pop(context);
                },
                child: const Text("Create"),
              ),
            ],
          );
        },
      );
    },
  );
}
void _showAssignDialog(
    BuildContext context,
    int issueId,
    List<dynamic> team,
    ) {
  showDialog(
    context: context,
    builder: (_) {
      return AlertDialog(
        title: const Text("Assign Member"),
        content: SizedBox(
          width: 300,
          child: ListView(
            shrinkWrap: true,
            children: team.map((member) {
              final name = member['fullName'] ?? "";
              final id = member['id'];

              return ListTile(
                leading: CircleAvatar(
                  child: Text(name.isNotEmpty ? name[0] : "?"),
                ),
                title: Text(name),
                onTap: () async {
                  await context.read<IssueCubit>()
                      .assignUser(issueId, id);
                  await context.read<IssueCubit>().getIssueById(issueId);

                  Navigator.pop(context);
                },
              );
            }).toList(),
          ),
        ),
      );
    },
  );
}
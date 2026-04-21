import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_project_managerment/common/util/date_format.dart';
import 'package:flutter_project_managerment/presentaion/issue/bloc/issue_state.dart';
import '../bloc/issue_cubit.dart';

class RightPanel extends StatelessWidget {
  final Map<String, dynamic> issue;

  const RightPanel({super.key, required this.issue});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<IssueCubit, IssueState>(
      builder: (context, state) {

        // tìm issue mới nhất từ state
        final updatedIssue = state.issues.firstWhere(
              (e) => e['id'] == issue['id'],
          orElse: () => issue,
        );

        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(12),
            color: Colors.white,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              /// STATUS
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                decoration: BoxDecoration(
                  color: getStatusColor(updatedIssue['status']),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: DropdownButtonFormField<String>(
                  value: updatedIssue['status'],
                  decoration: const InputDecoration(
                    labelText: "Status",
                    border: OutlineInputBorder(),
                  ),
                  items: ["OPEN", "IN_PROGRESS", "DONE"]
                      .map((e) => DropdownMenuItem(
                    value: e,
                    child: Text(e),
                  ))
                      .toList(),
                  onChanged: (value) {
                    if (value != null) {
                      context.read<IssueCubit>()
                          .updateStatus(updatedIssue['id'], value);
                    }
                  },
                ),
              ),

              const SizedBox(height: 20),

              _infoRow("Assignee", updatedIssue['assigneeName'] ?? "Unassigned"),
              _infoRow("Project", updatedIssue['projectName'] ?? ""),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Priority",
                      style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
                  _priorityBadge(updatedIssue['priority']),
                ],
              ),
              const SizedBox(height: 10),
              _infoRow("Due Date",formatDate( updatedIssue['dueDate'] as String?) ?? "No date"),
            ],
          ),
        );
      },
    );
  }

  /// TEXT ROW
  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
          Flexible(
            child: Text(
              value,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  /// PRIORITY BADGE
  Widget _priorityBadge(String? priority) {
    Color color;

    switch (priority) {
      case "HIGH":
        color = Colors.red;
        break;
      case "MEDIUM":
        color = Colors.orange;
        break;
      default:
        color = Colors.green;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        priority ?? "",
        style:  TextStyle(color: Colors.grey[800]),
      ),
    );
  }
  //mau sac status
  Color getStatusColor(String? status) {
    switch (status) {
      case "IN_PROGRESS":
        return Colors.orange;
      case "DONE":
        return Colors.green;
      default:
        return Colors.blue;
    }
  }
}
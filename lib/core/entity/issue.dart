import 'package:flutter_project_managerment/core/entity/comment.dart';

import 'user.dart';

class Issue {
  final int id;
  final String title;
  final String description;
  final String status;
  final String priority;
  final DateTime? dueDate;
  final List<String> tags;
  final int? assigneeId;
  final String? assigneeName;
  final List<Comment> comments;

  Issue({
    required this.id,
    required this.title,
    required this.description,
    required this.status,
    required this.priority,
    this.dueDate,
    required this.tags,
    this.assigneeId,
    this.assigneeName,
    required this.comments,
  });
}
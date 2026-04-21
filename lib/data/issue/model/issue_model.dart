import 'package:flutter_project_managerment/core/entity/issue.dart';
import 'package:flutter_project_managerment/data/comment/model/comment_model.dart';
import 'package:flutter_project_managerment/data/user/user_model.dart';

class IssueModel {
  final int id;
  final String title;
  final String description;
  final String status;
  final String priority;
  final DateTime? dueDate;
  final List<String> tags;
  final int? assigneeId;
  final String? assigneeName;
  final List<CommentModel> comments;

  IssueModel({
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

  factory IssueModel.fromJson(Map<String, dynamic> json) {
    return IssueModel(
      id: json['id'] ?? 0,
      title: json['title'] ?? "",
      description: json['description'] ?? "",
      status: json['status'] ?? "",
      priority: json['priority'] ?? "",
      assigneeId: json['assigneeId'],
      assigneeName: json['assigneeName'],
      dueDate: json['dueDate'] != null
          ? DateTime.tryParse(json['dueDate'])
          : null,

      tags: (json['tags'] as List?)
          ?.map((e) => e.toString())
          .toList() ??
          [],
      comments: (json['comments'] as List?)
          ?.map((e) => CommentModel.fromJson(e))
          .toList() ??
          [],
    );
  }


}
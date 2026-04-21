
import 'package:flutter_project_managerment/data/chat/model/chat_model.dart';
import 'package:flutter_project_managerment/data/issue/model/issue_model.dart';
import 'package:flutter_project_managerment/data/user/user_model.dart';

class ProjectModel {
  final int id;
  final String name;
  final String description;
  final String category;
  final List<String> tags;
  final ChatModel? chat;
  final UserModel? owner;
  final List<IssueModel> issues;
  final List<UserModel> team;

  ProjectModel({
    required this.id,
    required this.name,
    required this.description,
    required this.category,
    required this.tags,
    this.chat,
    this.owner,
    required this.issues,
    required this.team,
  });

  factory ProjectModel.fromJson(Map<String, dynamic> json) {
    return ProjectModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? "",
      description: json['description'] ?? "",
      category: json['category'] ?? "",
      tags: (json['tags'] as List?)?.map((e) => e.toString()).toList() ?? [],

      chat: json['chat'] != null ? ChatModel.fromJson(json['chat']) : null,

      owner: json['owner'] != null ? UserModel.fromJson(json['owner']) : null,

      issues: (json['issues'] as List?)
          ?.map((e) => IssueModel.fromJson(e))
          .toList() ??
          [],

      team: (json['team'] as List?)
          ?.map((e) => UserModel.fromJson(e))
          .toList() ??
          [],
    );
  }

}
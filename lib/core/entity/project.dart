import 'package:flutter_project_managerment/core/entity/chat.dart';
import 'package:flutter_project_managerment/core/entity/issue.dart';

import 'user.dart';

class Project {
  final int id;
  final String name;
  final String description;
  final String category;
  final List<String> tags;
  final Chat? chat;
  final User? owner;
  final List<Issue> issues;
  final List<User> team;

  Project({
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
}
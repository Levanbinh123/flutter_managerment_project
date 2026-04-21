

import 'package:flutter_project_managerment/core/mappers/user_mapper.dart';

import '../../data/project/model/project_model.dart';
import '../entity/project.dart';
import 'chat_mapper.dart';
import 'issue_mapper.dart';

class ProjectMapper {
  static Project toEntity(ProjectModel model) {
    return Project(
      id: model.id,
      name: model.name,
      description: model.description,
      category: model.category,
      tags: model.tags,

      chat: model.chat != null
          ? ChatMapper.toEntity(model.chat!)
          : null,

      owner: model.owner != null
          ? UserMapper.toEntity(model.owner!)
          : null,

      issues: model.issues
          .map((e) => IssueMapper.toEntity(e))
          .toList(),

      team: model.team
          .map((e) => UserMapper.toEntity(e))
          .toList(),
    );
  }
}
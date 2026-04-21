

import 'package:flutter_project_managerment/core/entity/issue.dart';
import 'package:flutter_project_managerment/core/mappers/comment_mapper.dart';
import 'package:flutter_project_managerment/data/issue/model/issue_model.dart';

class IssueMapper {
  static Issue toEntity(IssueModel model) {
    return Issue(
      id: model.id,
      title: model.title,
      description: model.description,
      status: model.status,
      priority: model.priority,
      dueDate: model.dueDate,
      tags: model.tags,
      assigneeId: model.assigneeId,
      assigneeName: model.assigneeName,
      comments: model.comments
          .map((e) => CommentMapper.toEntity(e))
          .toList(),
    );
  }
}
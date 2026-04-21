
import 'package:flutter_project_managerment/core/entity/comment.dart';
import 'package:flutter_project_managerment/core/mappers/user_mapper.dart';
import 'package:flutter_project_managerment/data/comment/model/comment_model.dart';

import '../entity/user.dart';

class CommentMapper {
  static Comment toEntity(CommentModel model) {
    return Comment(
      id: model.id,
      content: model.content,
      createdDateTime:
      model.createdDateTime ?? DateTime.now(),
      user: model.user != null
          ? UserMapper.toEntity(model.user!)
          : User(
        id: 0,
        fullName: "Unknown",
        email: "",
        role: 0,
      ),
    );
  }
}
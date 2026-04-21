

import 'package:flutter_project_managerment/core/entity/user.dart';
import 'package:flutter_project_managerment/data/user/user_model.dart';

class UserMapper {
  static User toEntity(UserModel model) {
    return User(
      id: model.id,
      fullName: model.fullName,
      email: model.email,
      projectSize: model.projectSize,
      role: model.role,
    );
  }
}
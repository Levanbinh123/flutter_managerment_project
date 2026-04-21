
import 'package:flutter_project_managerment/data/user/user_model.dart';

class CommentModel {
  final int id;
  final String content;
  final DateTime? createdDateTime;
  final UserModel? user;

  CommentModel({
    required this.id,
    required this.content,
    this.createdDateTime,
     this.user,
  });

  factory CommentModel.fromJson(Map<String, dynamic> json) {
    return CommentModel(
      id: json['id'] ?? 0,
      content: json['content'] ?? "",

      createdDateTime: json['createdDateTime'] != null
          ? DateTime.tryParse(json['createdDateTime'])
          : null,

      user: json['user'] != null
          ? UserModel.fromJson(json['user'])
          : null,
           //  xử lý null
    );
  }


}
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

import '../../../core/network/dio_client.dart';
import '../../../service_locator.dart';

abstract class CommentService {
  Future<Either> createComment(Map<String, dynamic> data);
  Future<Either> deleteComment(int commentId);
  Future<Either> getCommentsByIssue(int issueId);
}

class CommentApiServiceImpl extends CommentService {
  final String baseUrl = "api/comments";

  /// CREATE COMMENT
  @override
  Future<Either<dynamic, dynamic>> createComment(
      Map<String, dynamic> data) async {
    try {
      var response = await sl<DioClient>().post(
        baseUrl,
        data: data,
      );

      return Right(response.data);
    } on DioException catch (e) {
      return Left(e.response?.data['message'] ?? "Error");
    }
  }

  /// DELETE COMMENT
  @override
  Future<Either<dynamic, dynamic>> deleteComment(int commentId) async {
    try {
      var response = await sl<DioClient>().delete(
        '$baseUrl/$commentId',
      );

      return Right(response.data);
    } on DioException catch (e) {
      return Left(e.response?.data['message'] ?? "Error");
    }
  }

  /// GET COMMENTS BY ISSUE
  @override
  Future<Either<dynamic, dynamic>> getCommentsByIssue(
      int issueId) async {
    try {
      var response = await sl<DioClient>().get(
        '$baseUrl/$issueId',
      );

      return Right(response.data);
    } on DioException catch (e) {
      return Left(e.response?.data['message'] ?? "Error");
    }
  }
}
import 'package:equatable/equatable.dart';

class CommentState extends Equatable {
  final bool isLoading;
  final List<dynamic> comments;
  final String? errorMessage;

  const CommentState({
    this.isLoading = false,
    this.comments = const [],
    this.errorMessage,
  });

  CommentState copyWith({
    bool? isLoading,
    List<dynamic>? comments,
    String? errorMessage,
  }) {
    return CommentState(
      isLoading: isLoading ?? this.isLoading,
      comments: comments ?? this.comments,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [isLoading, comments, errorMessage];
}
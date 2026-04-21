import 'package:equatable/equatable.dart';

class IssueState extends Equatable{
  final bool isLoading;
  final List<dynamic> issues;
  final dynamic issue;
  final String? errorMessage;
  const IssueState({
    this.isLoading = false,
    this.issues = const [],
    this.issue,
    this.errorMessage,
  });

  IssueState copyWith({
    bool? isLoading,
    List<dynamic>? issues,
    dynamic issue,
    String? errorMessage,
  }) {
    return IssueState(
      isLoading: isLoading ?? this.isLoading,
      issues: issues ?? this.issues,
      issue: issue ?? this.issue,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [isLoading, issues, issue, errorMessage];

}
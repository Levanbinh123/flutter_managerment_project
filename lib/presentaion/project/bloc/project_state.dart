import 'package:equatable/equatable.dart';

abstract class ProjectState extends Equatable {
  @override
  List<Object?> get props => [];
}

class ProjectInitial extends ProjectState {}

class ProjectLoading extends ProjectState {}

class ProjectLoaded extends ProjectState {
  final dynamic data;

  ProjectLoaded(this.data);

  @override
  List<Object?> get props => [data];
}
class ProjectDetailLoaded extends ProjectState {
  final dynamic project;

  ProjectDetailLoaded(this.project);

  @override
  List<Object?> get props => [project];
}

class ProjectError extends ProjectState {
  final String message;

  ProjectError(this.message);

  @override
  List<Object?> get props => [message];
}
class ProjectJoined extends ProjectState {
  final int projectId;

  ProjectJoined({required this.projectId});

  @override
  List<Object?> get props => [projectId];
}
import 'package:flutter_project_managerment/core/network/dio_client.dart';
import 'package:flutter_project_managerment/data/auth/repository/auth.dart';
import 'package:flutter_project_managerment/data/auth/source/auth_service.dart';
import 'package:flutter_project_managerment/data/comment/repository/comment.dart';
import 'package:flutter_project_managerment/data/comment/source/comment.dart';
import 'package:flutter_project_managerment/data/issue/repository/issue.dart';
import 'package:flutter_project_managerment/data/issue/source/issue.dart';
import 'package:flutter_project_managerment/data/project/repository/project.dart';
import 'package:flutter_project_managerment/data/project/source/project_service.dart';
import 'package:flutter_project_managerment/domain/auth/repositories/auth.dart';
import 'package:flutter_project_managerment/domain/auth/usecase/is_logged_in.dart';
import 'package:flutter_project_managerment/domain/auth/usecase/signin.dart';
import 'package:flutter_project_managerment/domain/auth/usecase/signup.dart';
import 'package:flutter_project_managerment/domain/comment/repositories/comment.dart';
import 'package:flutter_project_managerment/domain/comment/usecase/create_comment.dart';
import 'package:flutter_project_managerment/domain/comment/usecase/delete_comment.dart';
import 'package:flutter_project_managerment/domain/comment/usecase/get_comment_by_issue_id.dart';
import 'package:flutter_project_managerment/domain/issue/repositories/issue.dart';
import 'package:flutter_project_managerment/domain/issue/usecase/assign_user_to_issue.dart';
import 'package:flutter_project_managerment/domain/issue/usecase/create_issue.dart';
import 'package:flutter_project_managerment/domain/issue/usecase/delete_issue.dart';
import 'package:flutter_project_managerment/domain/issue/usecase/get_issue_by_id.dart';
import 'package:flutter_project_managerment/domain/issue/usecase/get_issue_by_project.dart';
import 'package:flutter_project_managerment/domain/issue/usecase/update_status.dart';
import 'package:flutter_project_managerment/domain/project/repositories/project.dart';
import 'package:flutter_project_managerment/domain/project/usecase/accept_invitation.dart';
import 'package:flutter_project_managerment/domain/project/usecase/create_project.dart';
import 'package:flutter_project_managerment/domain/project/usecase/delete_project.dart';
import 'package:flutter_project_managerment/domain/project/usecase/get_project.dart';
import 'package:flutter_project_managerment/domain/project/usecase/get_project_by_id.dart';
import 'package:flutter_project_managerment/domain/project/usecase/invite_user.dart';
import 'package:flutter_project_managerment/domain/project/usecase/search_project.dart';
import 'package:flutter_project_managerment/domain/project/usecase/update_project.dart';
import 'package:get_it/get_it.dart';

import 'data/chat/repository/chat_repo_impl.dart';
import 'data/chat/source/chat.dart';
import 'domain/chat/repositories/chat_repo.dart';
import 'domain/chat/usecase/get_messages_usecase.dart';
import 'domain/chat/usecase/send_message_use_case.dart';

final sl=GetIt.instance;
void setupServiceLocator(){
  sl.registerSingleton<DioClient>(DioClient());



  // SERVICE
  sl.registerLazySingleton<ChatService>(() => ChatApiServiceImpl());
  sl.registerSingleton<ProjectService>(ProjectApiServiceImpl());
  sl.registerSingleton<AuthService>(AuthApiServiceImpl());
  sl.registerSingleton<IssueService>(IssueApiServiceImpl());
  sl.registerSingleton<CommentService>(CommentApiServiceImpl());
  // REPOSITORY
  sl.registerSingleton<ProjectRepository>(
    ProjectRepositoryImpl(sl<ProjectService>()),
  );
  sl.registerSingleton<AuthRepository>(
    AuthRepositoryImpl(),
  );
  sl.registerSingleton<ChatRepository>(
    ChatRepositoryImpl(),
  );
  sl.registerSingleton<IssueRepository>(IssueRepositoryImpl());
  sl.registerSingleton<CommentRepository>(CommentRepositoryImpl());
  //usecase
  sl.registerSingleton<SignupUseCase>(SignupUseCase());
  sl.registerSingleton<SigninUseCase>(SigninUseCase());
  sl.registerSingleton<IsLoggedInUseCase>(IsLoggedInUseCase());
  sl.registerSingleton<AcceptInvitationUseCase>(AcceptInvitationUseCase());
  sl.registerSingleton<CreateProjectUseCase>(CreateProjectUseCase());
  sl.registerSingleton<DeleteProjectUseCase>(DeleteProjectUseCase());
  sl.registerSingleton<GetProjectsUseCase>(GetProjectsUseCase());
  sl.registerSingleton<GetProjectByIdUseCase>(GetProjectByIdUseCase());
  sl.registerSingleton<InviteUserUseCase>(InviteUserUseCase());
  sl.registerSingleton<SearchProjectUseCase>(SearchProjectUseCase());
  sl.registerSingleton<UpdateProjectUseCase>(UpdateProjectUseCase());
  ///chat
  sl.registerLazySingleton(() => SendMessageUseCase());
  sl.registerLazySingleton(() => GetMessagesUseCase());
  //issue
  sl.registerSingleton<AssignUserToIssueUseCase>(AssignUserToIssueUseCase());
  sl.registerSingleton<CreateIssueUseCase>(CreateIssueUseCase());
  sl.registerSingleton<DeleteIssueUseCase>(DeleteIssueUseCase());
  sl.registerSingleton<GetIssueByIdUseCase>(GetIssueByIdUseCase());
  sl.registerSingleton<GetIssueByProjectUseCase>(GetIssueByProjectUseCase());
  sl.registerSingleton<UpdateIssueStatusUseCase>(UpdateIssueStatusUseCase());
  //comment
  sl.registerSingleton<CreateCommentUseCase>(CreateCommentUseCase());
  sl.registerSingleton<DeleteCommentUseCase>(DeleteCommentUseCase());
  sl.registerSingleton<GetCommentsByIssueUseCase>(GetCommentsByIssueUseCase());
}
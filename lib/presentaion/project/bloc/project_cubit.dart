import 'package:bloc/bloc.dart';
import 'package:flutter_project_managerment/common/message/invitation_acc.dart';
import 'package:flutter_project_managerment/domain/project/dto/create_project_params.dart';
import 'package:flutter_project_managerment/domain/project/dto/get_project_params.dart';
import 'package:flutter_project_managerment/domain/project/dto/update_project_params.dart';
import 'package:flutter_project_managerment/domain/project/usecase/accept_invitation.dart';
import 'package:flutter_project_managerment/domain/project/usecase/create_project.dart';
import 'package:flutter_project_managerment/domain/project/usecase/get_project.dart';
import 'package:flutter_project_managerment/domain/project/usecase/search_project.dart';
import 'package:flutter_project_managerment/domain/project/usecase/update_project.dart';
import 'package:flutter_project_managerment/presentaion/project/bloc/project_state.dart';

import '../../../domain/project/dto/invite_params.dart';
import '../../../domain/project/usecase/delete_project.dart';
import '../../../domain/project/usecase/get_project_by_id.dart';
import '../../../domain/project/usecase/invite_user.dart';
import '../../../service_locator.dart';

class ProjectCubit extends Cubit<ProjectState>{
  ProjectCubit() : super(ProjectInitial());
  String? currentCategory;
  String? currentTag;
  Future<void> getProjects({String? category, String? tag}) async{
    emit(ProjectLoading());
    final result=await sl<GetProjectsUseCase>()(
      GetProjectsParams(
        category: category,
        tag: tag
      )
    );
    print(result);
    result.fold((error)=>emit(ProjectError(error.toString())),
        (data)=>emit(ProjectLoaded(data))

    );


  }
  Future<void> createProject({
    required String name,
    String? description,
    String? category,
    required List<String> tags
  }) async {
    emit(ProjectLoading());

    final params = CreateProjectsParams(
      name: name,
      description: description,
      category: category,
      tags: tags
    );

    final result = await sl<CreateProjectUseCase>()(params);

    result.fold(
          (error) {
        emit(ProjectError(error.toString()));
      },
          (data) async {
        print("CREATE SUCCESS: $data");

        await getProjects(); // reload list
      },
    );
  }
  Future<void> updateProject({
    required int id,
    required Map<String, dynamic> data
})async{
    emit(ProjectLoading());
    final params=UpdateProjectParams(id: id, data: data);
    final result=await sl<UpdateProjectUseCase>()(params);
    result.fold((error)=>emit(ProjectError(error.toString())),
        (data)async{
      await getProjects(category: currentCategory,tag: currentTag);
        });
  }
  Future<void> deleteProject(int id) async {
    emit(ProjectLoading());

    final result = await sl<DeleteProjectUseCase>()(id);

    result.fold(
          (error) => emit(ProjectError(error.toString())),
          (data) async {
        await getProjects(category: currentCategory, tag: currentTag);
      },
    );
  }
  Future<void> searchProjects(String keyword)async{
    emit(ProjectLoading());
    final result=await sl<SearchProjectUseCase>()(keyword);
    result.fold((error)=>emit(ProjectError(error.toString())),
        (data)=>emit(ProjectLoaded(data)));

  }
  Future<void> getProjectById(int id) async {
    emit(ProjectLoading());

    final result = await sl<GetProjectByIdUseCase>()(id);

    result.fold(
          (error) => emit(ProjectError(error.toString())),
          (data) => emit(ProjectDetailLoaded(data)) // wrap list
    );
  }
  // ================= INVITE =================
  Future<void> inviteUser({
    required String email,
    required int projectId,
  }) async {
    emit(ProjectLoading());

    final result = await sl<InviteUserUseCase>()(
      InviteParams(email, projectId),
    );

    result.fold(
          (error) => emit(ProjectError(error.toString())),
          (data) async {
        await getProjectById(projectId);
      },
    );
  }
  Future<void> acceptInvitation(String token)async{
    print(" CALLING ACCEPT INVITATION API...");
    print("TOKEN: $token");
    emit(ProjectLoading());
    final result=await sl<AcceptInvitationUseCase>()(token);
    result.fold(
          (error) {
        print(" ERROR: $error");
        emit(ProjectError(error.toString()));
      },
          (data)async {
        print(" ACCEPT SUCCESS");
        await getProjects();
        emit(ProjectJoined(projectId: data['projectId']));
      },
    );
  }
  // ================= FILTER =================
  void filterByCategory(String category) {
    if (category == "all") {
      getProjects();
    } else {
      getProjects(category: category);
    }
  }

  void filterByTag(String tag) {
    getProjects(tag: tag);
  }
  void filterMyProjects(){
    getProjects(category: "my");
  }

}
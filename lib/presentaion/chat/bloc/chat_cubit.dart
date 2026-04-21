import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/chat/usecase/get_messages_usecase.dart';
import '../../../domain/chat/usecase/send_message_use_case.dart';
import '../../../service_locator.dart';
import 'chat_state.dart';

class ChatCubit extends Cubit<ChatState> {
  ChatCubit() : super(ChatInitial());

  // ================= GET MESSAGES =================
  Future<void> getMessages(int projectId) async {
    emit(ChatLoading());

    final result = await sl<GetMessagesUseCase>()(projectId);

    result.fold(
          (error) {
        emit(ChatError(error.toString()));
      },
          (data) {
        emit(ChatLoaded(data));
      },
    );
  }

  // ================= SEND MESSAGE =================
  Future<void> sendMessage({
    required int projectId,
    required String content,
  }) async {
    final result = await sl<SendMessageUseCase>().call(
      projectId: projectId,
      content: content,
    );

    result.fold(
          (error) {
        emit(ChatError(error.toString()));
      },
          (data) async {
        // gửi xong thì reload chat
        await getMessages(projectId);
      },
    );
  }
}
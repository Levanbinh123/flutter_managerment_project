import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/chat_cubit.dart';
import '../bloc/chat_state.dart';

class ChatBox extends StatefulWidget {
  final int projectId;
  final int senderId;
  const ChatBox({super.key, required this.projectId,
    required this.senderId,});

  @override
  State<ChatBox> createState() => _ChatBoxState();
}

class _ChatBoxState extends State<ChatBox> {
  final TextEditingController _controller= TextEditingController();
  @override
  void initState() {
    super.initState();

    // load messages khi mở chat
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ChatCubit>().getMessages(widget.projectId);
    });
  }
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        border: Border(left: BorderSide(color: Colors.grey))

      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            child: const Text(
              "Chat Box",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          const Divider(),
          Expanded(
            child: BlocBuilder<ChatCubit, ChatState>(
              builder: (context, state) {
                if (state is ChatLoading) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (state is ChatLoaded) {
                  final messages = state.messages;

                  if (messages.isEmpty) {
                    return const Center(child: Text("No messages yet"));
                  }

                  return ListView.builder(
                    padding: const EdgeInsets.all(8),
                    itemCount: messages.length,
                    itemBuilder: (context, index) {
                      final msg = messages[index];

                      final isMe = msg['senderId'] == widget.senderId;

                      return Align(
                        alignment:
                        isMe ? Alignment.centerRight : Alignment.centerLeft,
                        child: Container(
                          margin: const EdgeInsets.symmetric(vertical: 4),
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: isMe
                                ? Colors.blue
                                : Colors.grey.shade300,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            msg['content'] ?? '',
                            style: TextStyle(
                              color: isMe ? Colors.white : Colors.black,
                            ),
                          ),
                        ),
                      );
                    },
                  );
                }

                if (state is ChatError) {
                  return Center(child: Text(state.message));
                }

                return const Center(child: Text("No messages yet"));
              },
            ),
          ),

          // ================= INPUT =================
          Padding(
            padding: const EdgeInsets.all(8),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      hintText: "Type message...",
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.send),
                  onPressed: () {
                    final text = _controller.text.trim();

                    if (text.isEmpty) return;

                    context.read<ChatCubit>().sendMessage(
                      projectId: widget.projectId,
                      content: text,
                    );

                    _controller.clear();
                  },
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}

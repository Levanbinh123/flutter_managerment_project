import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/comment_cubit.dart';
import '../bloc/comment_state.dart';

class CommentWidget extends StatefulWidget {
  final int issueId;

  const CommentWidget({super.key, required this.issueId});

  @override
  State<CommentWidget> createState() => _CommentWidgetState();
}

class _CommentWidgetState extends State<CommentWidget> {
  final TextEditingController controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    /// load comment khi mở màn hình
    context.read<CommentCubit>().getCommentsByIssue(widget.issueId);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ///  LIST COMMENT
        SizedBox(
          height: 250,
          child: BlocBuilder<CommentCubit, CommentState>(
            builder: (context, state) {
              if (state.isLoading) {
                return const Center(child: CircularProgressIndicator());
              }
              if (state.comments.isEmpty) {
                return const Center(child: Text("No comments"));
              }
              return ListView.builder(
                itemCount: state.comments.length,
                itemBuilder: (_, index) {
                  final c = state.comments[index];
                  print("Kiem tra comment");
                  print(c);

                  return ListTile(
                    leading: CircleAvatar(
                      child: Text(
                        c.user.fullName.isNotEmpty
                            ? c.user.fullName[0]
                            : "U",
                      ),
                    ),
                    title: Text(c.user.fullName),
                    subtitle: Text(c.content),

                    trailing: IconButton(
                      icon: const Icon(Icons.delete, size: 18),
                      onPressed: () {
                        context.read<CommentCubit>().deleteComment(c.id);
                      },
                    ),
                  );
                },
              );
            },
          ),
        ),

        const SizedBox(height: 10),

        ///  INPUT
        Row(
          children: [
            const CircleAvatar(child: Text("U")),
            const SizedBox(width: 10),

            Expanded(
              child: TextField(
                controller: controller,
                decoration: InputDecoration(
                  hintText: "Add a comment...",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ),

            const SizedBox(width: 10),

            ElevatedButton(
              onPressed: () {
                final text = controller.text.trim();
                if (text.isEmpty) return;

                context
                    .read<CommentCubit>()
                    .createComment(widget.issueId, text);

                controller.clear();
              },
              child: const Text("Send"),
            )
          ],
        )
      ],
    );
  }
}
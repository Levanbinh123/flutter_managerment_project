import 'package:flutter/material.dart';
import 'package:flutter_project_managerment/presentaion/issue/widgets/_leftContent.dart';
import 'package:go_router/go_router.dart';

import '../widgets/right_panel.dart';

class IssueDetailPage extends StatelessWidget {
  final Map<String, dynamic> issue;

  const IssueDetailPage({super.key, required this.issue});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: (){
          context.pop();

        }, icon:  Icon(Icons.arrow_back,color: Colors.grey[900],)),
          backgroundColor: Colors.grey[100],
          title: Text("Issue Detail", style: TextStyle(color: Colors.grey[900],fontWeight: FontWeight.bold),)),
      body: Padding(
        padding: EdgeInsets.all(25),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(flex: 7, child: LeftContent(issue: issue)),
            const SizedBox(width: 20),
            Expanded(flex: 3, child: RightPanel(issue: issue)),
          ],
        ),
      )
    );
  }
}
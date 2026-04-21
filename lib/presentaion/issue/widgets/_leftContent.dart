import 'package:flutter/material.dart';

import '../../comment/pages/commnet_widget.dart';

class LeftContent extends StatelessWidget {
 final Map<String, dynamic> issue;
  const LeftContent({super.key,required this.issue});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: SingleChildScrollView(
        child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                issue['title'] ?? "",
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
        
              const Text("Description :",
                  style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20)),
              const SizedBox(height: 8),
        
              Text(issue['description'] ?? ""),
        
              const SizedBox(height: 30),
        
              const Text("Activity",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
        
              const SizedBox(height: 10),
        
              Row(
                children: [
                  _tab("All"),
                  _tab("Comments", active: true),
                  _tab("History"),
                ],
              ),
        
              const SizedBox(height: 15),
              CommentWidget(issueId: issue['id'])
        
        
            ],
          ),
      ),
    );
    }

    Widget _tab(String text, {bool active = false}) {
      return Container(
        margin: const EdgeInsets.only(right: 8),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: active ? Colors.blue : Colors.grey[300],
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          text,
          style: TextStyle(color: active ? Colors.white : Colors.black),
        ),
      );
    }
  }

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/project_cubit.dart';

class FilterPanel extends StatefulWidget {
  const FilterPanel({super.key});

  @override
  State<FilterPanel> createState() => _FilterPanelState();
}

class _FilterPanelState extends State<FilterPanel> {
  String? selectedCategory = "all";
  String? selectedTag;

  final List<String> categories = [
    "all",
    "frontend",
    "backend",
    "mobile",
  ];

  final List<String> tags = [
    "react",
    "flutter",
    "springboot",
    "mysql",
  ];

  void _applyFilter() {
    print("CATEGORY: $selectedCategory");
    print("TAG: $selectedTag");
    context.read<ProjectCubit>().getProjects(
      category: selectedCategory == "all" ? null : selectedCategory,
      tag: selectedTag,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Filters",
              style: TextStyle(
                color: Colors.black,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
        
            const SizedBox(height: 20),
        
            /// CATEGORY
            Text("Category", style: TextStyle(color: Colors.grey[600])),
            ...categories.map((c) => _radioCategory(c)).toList(),
        
            const SizedBox(height: 20),
        
            /// TAG
            Text("Tags", style: TextStyle(color: Colors.grey[600])),
            ...tags.map((t) => _radioTag(t)).toList(),
        
            const SizedBox(height: 20),
        
            /// CLEAR BUTTON
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  setState(() {
                    selectedCategory = "all";
                    selectedTag = null;
                  });
                  _applyFilter();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey[700],
                ),
                child: const Text("Clear",style: TextStyle(color: Colors.white),),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _radioCategory(String value) {
    return RadioListTile<String>(
      value: value,
      groupValue: selectedCategory,
      onChanged: (val) {
        setState(() {
          selectedCategory = val;
        });
        _applyFilter();
      },
      title: Text(value, style: const TextStyle(color: Colors.black)),
      activeColor: Colors.black,
    );
  }

  Widget _radioTag(String value) {
    return RadioListTile<String>(
      value: value,
      groupValue: selectedTag,
      onChanged: (val) {
        setState(() {
          selectedTag = val;
        });
        _applyFilter();
      },
      title: Text(value, style: const TextStyle(color: Colors.black)),
      activeColor: Colors.green,
    );
  }
}
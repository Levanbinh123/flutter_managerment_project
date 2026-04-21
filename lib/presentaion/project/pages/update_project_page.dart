import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/project_cubit.dart';

class UpdateProjectPage extends StatefulWidget {
  final dynamic project;

  const UpdateProjectPage({super.key, required this.project});

  @override
  State<UpdateProjectPage> createState() => _UpdateProjectPageState();
}

class _UpdateProjectPageState extends State<UpdateProjectPage> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _nameController;
  late TextEditingController _descController;

  String? _selectedCategory;
  List<String> _selectedTags = [];

  bool _isLoading = false;

  final List<String> _categories = [
    "Frontend",
    "Backend",
    "Mobile",
    "DevOps",
    "UI/UX",
    "Database",
  ];

  final List<String> _tags = [
    "Springboot",
    "Flutter",
    "Python"
  ];

  @override
  void initState() {
    super.initState();

    // 🔥 PREFILL DATA
    _nameController =
        TextEditingController(text: widget.project['name'] ?? '');
    _descController =
        TextEditingController(text: widget.project['description'] ?? '');

    _selectedCategory = widget.project['category'];

    _selectedTags =
    List<String>.from(widget.project['tags'] ?? []); // clone list
  }

  InputDecoration _inputDecoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon),
      filled: true,
      fillColor: Colors.grey.shade100,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
    );
  }

  // ================= CATEGORY =================
  void _showCategoryPicker() {
    showModalBottomSheet(
      context: context,
      builder: (_) {
        return ListView(
          children: _categories.map((cat) {
            return ListTile(
              title: Text(cat),
              onTap: () {
                setState(() => _selectedCategory = cat);
                Navigator.pop(context);
              },
            );
          }).toList(),
        );
      },
    );
  }

  // ================= TAG =================
  void _showTagPicker() {
    showModalBottomSheet(
      context: context,
      builder: (_) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return ListView(
              children: _tags.map((tag) {
                final isSelected = _selectedTags.contains(tag);

                return ListTile(
                  leading: Icon(
                    isSelected
                        ? Icons.check_box
                        : Icons.check_box_outline_blank,
                  ),
                  title: Text(tag),
                  onTap: () {
                    setModalState(() {
                      if (isSelected) {
                        _selectedTags.remove(tag);
                      } else {
                        _selectedTags.add(tag);
                      }
                    });

                    setState(() {});
                  },
                );
              }).toList(),
            );
          },
        );
      },
    );
  }

  Widget _buildTagChips() {
    if (_selectedTags.isEmpty) {
      return const Text("Select Tags",
          style: TextStyle(color: Colors.grey));
    }

    return Wrap(
      spacing: 6,
      children: _selectedTags.map((tag) {
        return Chip(
          label: Text(tag),
          onDeleted: () {
            setState(() => _selectedTags.remove(tag));
          },
        );
      }).toList(),
    );
  }

  // ================= UPDATE =================
  Future<void> _updateProject() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    await context.read<ProjectCubit>().updateProject(
      id: widget.project['id'],
      data: {
        "name": _nameController.text.trim(),
        "description": _descController.text.trim(),
        "category": _selectedCategory,
        "tags": _selectedTags,
      },
    );

    if (mounted) Navigator.pop(context);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F5F7),
      appBar: AppBar(
        title:  Text("Update Project",style: TextStyle(
          color: Colors.grey[900],fontSize: 20, fontWeight: FontWeight.bold
        ),),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            margin: const EdgeInsets.all(16),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      "Edit Project",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 20),

                    TextFormField(
                      controller: _nameController,
                      decoration:
                      _inputDecoration("Name", Icons.title),
                      validator: (v) =>
                      v!.isEmpty ? "Enter name" : null,
                    ),

                    const SizedBox(height: 12),

                    TextFormField(
                      controller: _descController,
                      maxLines: 3,
                      decoration:
                      _inputDecoration("Description", Icons.description),
                    ),

                    const SizedBox(height: 12),

                    // CATEGORY
                    GestureDetector(
                      onTap: _showCategoryPicker,
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade100,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.category),
                            const SizedBox(width: 10),
                            Text(_selectedCategory ?? "Select Category"),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),

                    // TAG
                    GestureDetector(
                      onTap: _showTagPicker,
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade100,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Icon(Icons.local_offer),
                            const SizedBox(width: 10),
                            Expanded(child: _buildTagChips()),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton(
                        onPressed: _isLoading ? null : _updateProject,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.grey[500],
                        ),
                        child: _isLoading
                            ? const CircularProgressIndicator(
                            color: Colors.white)
                            : Text("Update",style: TextStyle(fontWeight: FontWeight.bold,color: Colors.grey[900],fontSize: 20),),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
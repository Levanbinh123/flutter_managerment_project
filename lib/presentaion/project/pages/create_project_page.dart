import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../common/util/responsive_util.dart';
import '../bloc/project_cubit.dart';
class CreateProjectPage extends StatefulWidget {
  const CreateProjectPage({super.key});

  @override
  State<CreateProjectPage> createState() => _CreateProjectPageState();
}

class _CreateProjectPageState extends State<CreateProjectPage> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _descController = TextEditingController();
  final List<String> _tags=[
    "Springboot",
    "Flutter",
    "Python"
  ];
  List<String> _selectedTags = [];

  String? _selectedCategory;
  bool _isLoading = false;

  final List<String> _categories = [
    "Frontend",
    "Backend",
    "Mobile",
    "DevOps",
    "UI/UX",
    "Database",
  ];

  void _showTagPicker() {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return ListView(
              children: _tags.map((tag) {
                final isSelected = _selectedTags.contains(tag);

                return ListTile(
                  leading: Icon(
                    isSelected ? Icons.check_box : Icons.check_box_outline_blank,
                    color: isSelected ? Colors.blue : null,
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

                    setState(() {}); // update UI ngoài
                  },
                );
              }).toList(),
            );
          },
        );
      },
    );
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

  void _showCategoryPicker() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return ListView(
          shrinkWrap: true,
          children: _categories.map((cat) {
            return ListTile(
              leading: const Icon(Icons.label),
              title: Text(cat),
              onTap: () {
                setState(() {
                  _selectedCategory = cat;
                });
                Navigator.pop(context);
              },
            );
          }).toList(),
        );
      },
    );
  }

  Future<void> _createProject() async {
    if (!_formKey.currentState!.validate()) return;

    if (_selectedCategory == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please select category")),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      await context.read<ProjectCubit>().createProject(
        name: _nameController.text.trim(),
        description: _descController.text.trim(),
        category: _selectedCategory!,
        tags: _selectedTags
      );

      if (mounted) Navigator.pop(context);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Create failed: $e")),
      );
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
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
        leading: ResponsiveUtil.isMobile(context)
            ? Builder(
          builder: (context) => IconButton(
            icon: Icon(Icons.menu, color: Colors.grey[900]),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        )
            : null,


        elevation: 0,
        backgroundColor: Colors.grey[100],
        title: Text(
          "Create project",
          style: TextStyle(
            color: Colors.grey[900],
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: Card(
            elevation: 4,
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
                      "New Project",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 20),

                    // NAME
                    TextFormField(
                      controller: _nameController,
                      decoration: _inputDecoration(
                        "Project Name",
                        Icons.title,
                      ),
                      validator: (v) =>
                      v == null || v.isEmpty ? "Enter project name" : null,
                    ),

                    const SizedBox(height: 12),

                    // DESCRIPTION
                    TextFormField(
                      controller: _descController,
                      maxLines: 3,
                      decoration: _inputDecoration(
                        "Description",
                        Icons.description,
                      ),
                    ),

                    const SizedBox(height: 12),

                    // CATEGORY SELECT (BOTTOM SHEET)
                    GestureDetector(
                      onTap: _showCategoryPicker,
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 16),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade100,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.category),
                            const SizedBox(width: 10),
                            Text(
                              _selectedCategory ?? "Select Category",
                              style: TextStyle(
                                color: _selectedCategory == null
                                    ? Colors.grey
                                    : Colors.black,
                              ),
                            ),
                            const Spacer(),
                            const Icon(Icons.arrow_drop_down),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),
                    GestureDetector(
                      onTap: _showTagPicker,
                      child: Container(
                        width: double.infinity,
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
                            const Icon(Icons.arrow_drop_down),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 10,),

                    // BUTTON
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton(
                        onPressed: _isLoading ? null : _createProject,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.grey[500],
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: _isLoading
                            ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          ),
                        )
                            :  Text(
                          "Create Project",
                          style: TextStyle(color:Colors.grey[900],fontWeight: FontWeight.bold,fontSize: 20),
                        ),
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
  Widget _buildTagChips() {
    if (_selectedTags.isEmpty) {
      return const Text(
        "Select Tags",
        style: TextStyle(color: Colors.grey),
      );
    }

    return Wrap(
      spacing: 6,
      children: _selectedTags.map((tag) {
        return Chip(
          label: Text(tag),
          backgroundColor: Colors.blue.shade50,
          deleteIcon: const Icon(Icons.close, size: 16),
          onDeleted: () {
            setState(() {
              _selectedTags.remove(tag);
            });
          },
        );
      }).toList(),
    );
  }
}
class CreateProjectsParams {
  final String? name;
  final String? description;
  final String? category;
  final List<String> tags;

  CreateProjectsParams({
    required this.name,
    required this.description,
    required this.category,
    required this.tags
  });
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'description': description,
      'category':category,
      'tags':tags
    };
  }
}
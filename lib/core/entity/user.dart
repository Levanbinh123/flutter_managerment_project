class User {
  final int id;
  final String fullName;
  final String email;
  final int? projectSize;
  final int role;

  User({
    required this.id,
     required this.fullName,
     required this.email,
    this.projectSize,
    required this.role
  });
}
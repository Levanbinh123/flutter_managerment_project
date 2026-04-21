class Invitation {
  final int id;
  final String token;
  final String email;
  final int projectId;

  Invitation({
    required this.id,
    required this.token,
    required this.email,
    required this.projectId,
  });
}
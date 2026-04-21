class UserModel {
  final int id;
  final String fullName;
  final String email;
  final int? projectSize;
  final int role;

  UserModel({
    required this.id,
    required this.fullName,
    required this.email,
     this.projectSize,
    required this.role,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id']??0,
      fullName: json['fullName']??"",
      email: json['email']??"",
      projectSize: json['projectSize'] is int
          ? json['projectSize']
          : int.tryParse(json['projectSize']?.toString() ?? "0"),
      role: json['role']??0,
    );
  }
}
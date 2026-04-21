class AuthResponseModel {
  final String token;
  final String message;

  AuthResponseModel({
    required this.token,
    required this.message,
  });

  factory AuthResponseModel.fromJson(Map<String, dynamic> json) {
    return AuthResponseModel(
      token: json['jwt'],
      message: json['message']??'',
    );
  }
}
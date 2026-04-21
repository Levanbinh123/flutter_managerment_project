class RegsterRequest {
  final String email;
  final String password;
  final String fullName;
  RegsterRequest({
    required this.email,
    required this.password,
    required this.fullName
  });
  Map<String,dynamic>toMap(){
    return {
      "email":email,
      "password":password,
      "fullName":fullName
    };
  }
}
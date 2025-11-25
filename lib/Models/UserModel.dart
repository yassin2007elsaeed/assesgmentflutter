class UserModel {
  final String message;
  final bool statusCode;

  UserModel({required this.message, required this.statusCode});

  factory UserModel.fromJeson(Map<String, dynamic> jeson) {
    return UserModel(
      message: jeson["message"],
     statusCode: jeson["statusCode"]
     );
  }
}

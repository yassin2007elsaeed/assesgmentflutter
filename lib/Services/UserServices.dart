import 'package:dio/dio.dart';
import 'package:flutter_assesgment/Models/UserModel.dart';

class Authservice {
  static Dio dio = Dio();
  
  static Future<UserModel> Signup(
    String name,
    String email,
    String passsword,
    String phoneNumber,
  ) async {
    try {
      Response response = await dio.post(
        "https://librarysystemflutterteam.runasp.net/api/Registration/SignUp",
        data: {
          "name": name,
          "email": email,
          "passsword": passsword,
          "phoneNumber": phoneNumber,
        },
      );
      return UserModel.fromJeson(response.data);
    } 
    catch (e) {
      throw Exception(e);
    }
  }

  static Future<UserModel> Loginpage(
    String email,
    String passsword,
    
  ) async {
    try {
      Response response = await dio.post(
        "https://librarysystemflutterteam.runasp.net/api/Registration/SignIn",
        data: {
          "email": email,
          "passsword": passsword,
        },
      );
      return UserModel.fromJeson(response.data);
    } 
    catch (e) {
      throw Exception(e);
    }
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_assesgment/Models/UserModel.dart';
import 'package:flutter_assesgment/Services/UserServices.dart';

class Authprovider extends ChangeNotifier {
  UserModel? model;
  
  Future<void> SignUp(
    String name,
    String email,
    String passsword,
    String phoneNumber,
  ) async {
    model = await Authservice.Signup(name, email, passsword, phoneNumber);
    notifyListeners();
  }

  Future<void> Login(String email, String passsword) async {
    model = await Authservice.Loginpage(email, passsword);
    notifyListeners();
  }
}

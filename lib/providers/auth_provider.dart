import 'package:flutter/material.dart';
import 'package:flutter_application_6/model/auth_model.dart';
import 'package:flutter_application_6/services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  AuthModel? model;
  Future<void> login(String email, String passowrd) async {
    model = await AuthService.login(email, passowrd);
    notifyListeners();
  }

  Future<void> signup(
    String email,
    String passowrd,
    String name,
    String phone,
  ) async {
    model = await AuthService.signup(email, passowrd, name, phone);
    notifyListeners();
  }
}

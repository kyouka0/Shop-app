import 'package:dio/dio.dart';
import 'package:flutter_application_6/model/auth_model.dart';

class AuthService {
  static Dio dio = Dio();

  static Future<AuthModel> login(String email, String passowrd) async {
    try {
      Response response = await dio.post(
        "https://librarysystemflutterteam.runasp.net/api/Registration/SignIn",
        data: {"email": email, "password": passowrd},
      );
      return AuthModel.fromJson(response.data);
    } on DioException catch (err) {
      throw (err);
    } catch (er) {
      throw (er);
    }
  }

  static Future<AuthModel> signup(
    String email,
    String passowrd,
    String name,
    String phone,
  ) async {
    try {
      Response response = await dio.post(
        "https://librarysystemflutterteam.runasp.net/api/Registration/SignUp",
        data: {
          "email": email,
          "password": passowrd,
          "phoneNumber": phone,
          "name": name,
        },
      );
      return AuthModel.fromJson(response.data);
    } on DioException catch (err) {
      throw (err);
    } catch (er) {
      throw (er);
    }
  }
}

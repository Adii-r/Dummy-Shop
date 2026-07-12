import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_model.dart';

class AuthDataSource {
  final Dio dio;

  AuthDataSource(this.dio);

  Future<UserModel> login({
    required String username,
    required String password,
  }) async {
    final response = await dio.post(
      "/auth/login",
      data: {
        "username": username,
        "password": password,
        "expiresInMins": 30,
      },
    );

    final user = UserModel.fromJson(response.data);

    final prefs = await SharedPreferences.getInstance();

    await prefs.setString("accessToken", user.accessToken);
    await prefs.setString("refreshToken", user.refreshToken);
    await prefs.setInt("userId", user.id);

    return user;

    return user;
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.remove("accessToken");
    await prefs.remove("refreshToken");
    await prefs.remove("userId");
  }

  Future<UserModel?> getCurrentUser() async {
    final prefs = await SharedPreferences.getInstance();

    final userId = prefs.getInt("userId");

    if (userId == null) {
      return null;
    }

    final response = await dio.get(
      "/users/$userId",
    );

    return UserModel.fromJson(response.data);
  }
}
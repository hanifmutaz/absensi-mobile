import 'dart:io';

import 'package:uas_absensi/model/user.dart';
import 'package:uas_absensi/services/api_client.dart';

class AuthService {
  final ApiClient client = ApiClient();

  AuthService() {
    client.onInit();
  }

  Future<User?> login(String username, String password) async {
    final response = await client.post("/auth/login", {
      "username": username,
      "password": password,
      "expiresInMins": 60,
    });

    if (response.status.code == HttpStatus.ok) {
      var user = User.fromMap(response.body);
      client.setToken(user.accessToken);
      return user;
    }
    return null;
  }

  // Security API Call - endpoint /auth/me butuh Bearer token,
  // kalau token tidak dikirim/salah maka server balikin 401.
  Future<User?> getProfile() async {
    final response = await client.get("/auth/me");
    if (response.status.code == HttpStatus.ok) {
      return User.fromMap(response.body);
    }
    return null;
  }
}

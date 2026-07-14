import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:uas_absensi/model/user.dart';
import 'package:uas_absensi/services/auth_service.dart';

class AuthController extends GetxController {
  final AuthService authService = AuthService();

  var isLoading = false.obs;
  var currentUser = Rxn<User>();

  bool get isLoggedIn => currentUser.value != null;

  Future<bool> login(String username, String password) async {
    isLoading(true);
    var user = await authService.login(username, password);
    isLoading(false);

    if (user == null) {
      Get.snackbar(
        "Login gagal",
        "Username atau password salah",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return false;
    }

    currentUser(user);
    return true;
  }

  Future<void> loadProfile() async {
    // memanggil endpoint yang butuh Bearer token (security api call)
    var profile = await authService.getProfile();
    if (profile != null) {
      currentUser(profile);
    }
  }

  void logout() {
    currentUser(null);
    authService.client.setToken("");
    Get.offAllNamed("/login");
  }
}

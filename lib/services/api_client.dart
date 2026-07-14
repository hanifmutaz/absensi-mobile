import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ApiClient extends GetConnect {
  String token = "";

  void setToken(String newToken) {
    token = newToken;
  }

  @override
  void onInit() {
    httpClient.baseUrl = "https://dummyjson.com";

    httpClient.addRequestModifier<dynamic>((request) {
      if (token.isNotEmpty) {
        request.headers["Authorization"] = "Bearer $token";
      }
      return request;
    });

    // kalau token expired / request ditolak, lempar balik ke login
    httpClient.addResponseModifier((request, response) {
      if (response.statusCode == 401) {
        Get.snackbar(
          "Sesi berakhir",
          "Silahkan login kembali",
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
      return response;
    });

    super.onInit();
  }
}

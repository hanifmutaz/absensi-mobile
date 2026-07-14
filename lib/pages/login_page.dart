import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:uas_absensi/controller/auth_controller.dart';
import 'package:uas_absensi/widgets/custom_button.dart';

// Widget Form - form login dengan validasi.
class LoginPage extends StatelessWidget {
  LoginPage({super.key});

  final _formKey = GlobalKey<FormState>();
  final Map<String, String> formData = {"username": "", "password": ""};
  final AuthController authController = Get.find<AuthController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Center(
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Icon(Icons.badge, size: 72, color: Colors.blueAccent),
                  const SizedBox(height: 12),
                  const Text(
                    "Absensi Karyawan",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 24),
                  TextFormField(
                    initialValue: "emilys",
                    decoration: const InputDecoration(
                      labelText: "Username",
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Username harus diisi!";
                      }
                      return null;
                    },
                    onSaved: (value) => formData["username"] = value!,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    initialValue: "emilyspass",
                    obscureText: true,
                    decoration: const InputDecoration(
                      labelText: "Password",
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Password harus diisi!";
                      }
                      return null;
                    },
                    onSaved: (value) => formData["password"] = value!,
                  ),
                  const SizedBox(height: 24),
                  Obx(
                    () => authController.isLoading.value
                        ? const Center(child: CircularProgressIndicator())
                        : CustomButton(
                            label: "Login",
                            icon: Icons.login,
                            onPressed: () async {
                              if (!_formKey.currentState!.validate()) return;
                              _formKey.currentState!.save();
                              bool ok = await authController.login(
                                formData["username"]!,
                                formData["password"]!,
                              );
                              if (ok) {
                                Get.offAllNamed("/home");
                              }
                            },
                          ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

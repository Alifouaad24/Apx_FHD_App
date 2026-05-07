import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dartz/dartz.dart';
import '../../../repositories/auth_repository.dart';
import '../../../core/failure.dart';
import '../../../models/user.dart';
import '../../../routes/app_pages.dart';

class AuthController extends GetxController {
  final AuthRepository _repo;
  AuthController(this._repo);

  // ================= LOGIN =================

  final loginFormKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passController = TextEditingController();

  var isLoginPasswordHidden = true;
  bool loading = false;

  // ================= REGISTER =================
            final registerFormKey = GlobalKey<FormState>();
bool isRegisterLoading = false;
  final emailRegisterController = TextEditingController();
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  var isRegisterPasswordHidden = true;
  var isConfirmPasswordHidden = true;

  User? user;

  // ================= LOGIN =================
  Future<void> login() async {
    if (!(loginFormKey.currentState?.validate() ?? false)) return;

    loading = true;
    update();

    final res = await _repo.login(
      emailController.text.trim(),
      passController.text.trim(),
    );

    res.fold(
      (failure) {
        loading = false;
        update();
        Get.snackbar("Error", failure.message);
      },
      (loginResponse) {
        user = loginResponse.user;
        loading = false;
        update();
        Get.offAllNamed(Routes.home);
      },
    );
  }

  // ================= REGISTER =================
  Future<void> register() async {

    if (passwordController.text != confirmPasswordController.text) {
      Get.snackbar("Error", "Passwords do not match");
      return;
    }

    isRegisterLoading = true;
    update();

    final result = await _repo.register(
      usernameController.text.trim(),
      emailRegisterController.text.trim().replaceAll(' ', '-'),
      passwordController.text.trim(),
    );

    result.fold(
      (failure) {
        isRegisterLoading = false;
        update();
        Get.snackbar("Error", failure.message);
      },
      (message) async {
        isRegisterLoading = false;
        update();
        Get.snackbar("Success", message);
        final result = await _repo.getMyData();
        result.fold(
          (failure) {
            Get.snackbar("Error", failure.message);
          },
          (username) {
            Get.offAllNamed(Routes.home);
          },
        );
        
      },
    );

    Get.snackbar("Success", "Registration data ready");
  }


}
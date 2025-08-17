import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:new_project/views/home_screen.dart';

import '../views/onboarding_screen.dart';

class LoginController extends GetxController {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  var selectedRole = 'buyer'.obs; // 'buyer' or 'seller'
  var isPasswordHidden = true.obs;
  var isLoading = false.obs;

  void togglePasswordVisibility() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }

  void selectRole(String role) {
    selectedRole.value = role;
  }

  Future<void> login() async {
    if (emailController.text.isEmpty || passwordController.text.isEmpty) {
      Get.snackbar("Error", "Please fill all fields");
      return;
    }

    isLoading.value = true;

    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 1));

      // Success - navigate to home
      Get.offAll(()=>HomePage());
    } finally {
      isLoading.value = false;
    }
  }


}
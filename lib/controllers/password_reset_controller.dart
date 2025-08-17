import 'package:get/get.dart';
import 'package:flutter/material.dart';

class PasswordResetController extends GetxController {
  // For Forgot Password Screen
  final emailController = TextEditingController();

  // For Verification Code Screen
  final codeController = TextEditingController();
  var countdown = 120.obs; // 2 minutes countdown
  var canResend = false.obs;

  // For New Password Screen
  final newPasswordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  var isPasswordHidden = true.obs;
  var isConfirmPasswordHidden = true.obs;

  void togglePasswordVisibility() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }

  void toggleConfirmPasswordVisibility() {
    isConfirmPasswordHidden.value = !isConfirmPasswordHidden.value;
  }

  void startCountdown() {
    countdown.value = 120;
    canResend.value = false;
    Future.doWhile(() async {
      await Future.delayed(const Duration(seconds: 1));
      countdown.value--;
      if (countdown.value <= 0) {
        canResend.value = true;
        return false;
      }
      return true;
    });
  }

  Future<void> sendResetLink() async {
    if (emailController.text.isEmpty) {
      Get.snackbar("Error", "Please enter your email");
      return;
    }
    // API call to send reset link
    startCountdown();
  }

  Future<void> verifyCode() async {
    if (codeController.text.isEmpty || codeController.text.length != 6) {
      Get.snackbar("Error", "Please enter valid verification code");
      return;
    }
    // API call to verify code
  }

  Future<void> resetPassword() async {
    if (newPasswordController.text.isEmpty ||
        confirmPasswordController.text.isEmpty) {
      Get.snackbar("Error", "Please enter and confirm your new password");
      return;
    }

    if (newPasswordController.text != confirmPasswordController.text) {
      Get.snackbar("Error", "Passwords don't match");
      return;
    }
    // API call to reset password
  }

  @override
  void onClose() {
    emailController.dispose();
    codeController.dispose();
    newPasswordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}
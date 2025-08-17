import 'package:get/get.dart';
import 'package:flutter/material.dart';

import '../views/login_screen.dart';

class SignUpController extends GetxController {
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final phoneController = TextEditingController();
  final addressController = TextEditingController();
  final cityController = TextEditingController();
  final stateController = TextEditingController();
  final zipController = TextEditingController();

  var isPasswordHidden = true.obs;
  var isTermsAccepted = false.obs;

  void togglePasswordVisibility() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }

  void toggleTerms(bool? value) {
    isTermsAccepted.value = value ?? false;
  }

  // In SignUpController
  void signUp() {
    if (!isTermsAccepted.value) {
      Get.snackbar("Error", "Please accept terms & conditions");
      return;
    }

    // Your signup logic...

    // After successful signup
    Get.offAll(() =>  LoginScreen());
  }
}

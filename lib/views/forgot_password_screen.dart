import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:new_project/views/verification_code_screen.dart';
import '../../controllers/password_reset_controller.dart';
import '../../utils/app_colors.dart';
import '../../utils/text_styles.dart';
import '../widgets/auth_text_field.dart';


class ForgotPasswordScreen extends StatelessWidget {
  ForgotPasswordScreen({super.key});

  final controller = Get.put(PasswordResetController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Forgot Password?',
              style: TextStyles.heading,
            ),
            const SizedBox(height: 8),
            Text(
              'Don\'t worry! Please choose a method associated with your account.',
              style: TextStyles.bodyText,
            ),
            const SizedBox(height: 32),
            Text(
              'Email',
              style: TextStyles.subheading,
            ),
            const SizedBox(height: 8),
            AuthTextField(
              controller: controller.emailController,
              hintText: 'Enter your email',
              prefixIcon: Icons.email,
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  controller.sendResetLink();
                  Get.to(() => VerificationCodeScreen());
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: Text(
                  'Continue',
                  style: TextStyles.buttonText,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
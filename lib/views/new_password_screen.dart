import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:new_project/views/password_reset_success_screen.dart';
import '../../controllers/password_reset_controller.dart';
import '../../utils/app_colors.dart';
import '../../utils/text_styles.dart';
import '../widgets/auth_text_field.dart';


class NewPasswordScreen extends StatelessWidget {
  NewPasswordScreen({super.key});

  final controller = Get.find<PasswordResetController>();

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
              'Set New Password',
              style: TextStyles.heading,
            ),
            const SizedBox(height: 8),
            Text(
              'Create your new password so you can share your memories again.',
              style: TextStyles.bodyText,
            ),
            const SizedBox(height: 32),
            Obx(() => AuthTextField(
              controller: controller.newPasswordController,
              hintText: 'Enter your password',
              prefixIcon: Icons.lock,
              obscureText: controller.isPasswordHidden.value,
              suffixIcon: IconButton(
                icon: Icon(
                  controller.isPasswordHidden.value
                      ? Icons.visibility_off
                      : Icons.visibility,
                ),
                onPressed: controller.togglePasswordVisibility,
              ),
            )),
            const SizedBox(height: 16),
            Obx(() => AuthTextField(
              controller: controller.confirmPasswordController,
              hintText: 'Confirm your password',
              prefixIcon: Icons.lock,
              obscureText: controller.isConfirmPasswordHidden.value,
              suffixIcon: IconButton(
                icon: Icon(
                  controller.isConfirmPasswordHidden.value
                      ? Icons.visibility_off
                      : Icons.visibility,
                ),
                onPressed: controller.toggleConfirmPasswordVisibility,
              ),
            )),
            const SizedBox(height: 8),
            TextButton(
              onPressed: () => Get.offAll(() =>  PasswordResetSuccessScreen()),
              child: Text(
                'Do you remember your password? Sign in',
                style: TextStyles.bodyText.copyWith(
                  color: AppColors.primary,
                ),
              ),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  controller.resetPassword();
                  Get.to(() => const PasswordResetSuccessScreen());
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: Text(
                  'Change Password',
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
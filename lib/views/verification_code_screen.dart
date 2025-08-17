import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/password_reset_controller.dart';
import '../../utils/app_colors.dart';
import '../../utils/text_styles.dart';
import '../widgets/pin_code_field.dart';
import 'new_password_screen.dart';


class VerificationCodeScreen extends StatelessWidget {
  VerificationCodeScreen({super.key});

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
              'Verification code',
              style: TextStyles.heading,
            ),
            const SizedBox(height: 8),
            Text(
              'Please check your phone. We have sent the code verification to your email account',
              style: TextStyles.bodyText,
            ),
            const SizedBox(height: 32),
            PinCodeField(controller: controller.codeController),
            const SizedBox(height: 16),
            Obx(() => TextButton(
              onPressed: controller.canResend.value ? () {
                controller.sendResetLink();
                controller.startCountdown();
              } : null,
              child: Text(
                controller.canResend.value
                    ? 'Resend code'
                    : 'Resend code in ${controller.countdown.value ~/ 60}:${(controller.countdown.value % 60).toString().padLeft(2, '0')}',
                style: TextStyles.bodyText.copyWith(
                  color: controller.canResend.value
                      ? AppColors.primary
                      : Colors.grey,
                ),
              ),
            )),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  controller.verifyCode();
                  Get.to(() => NewPasswordScreen());
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: Text(
                  'Verify',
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
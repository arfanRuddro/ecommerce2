import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:new_project/views/signup_view.dart';
import '../../controllers/login_controller.dart';
import '../../utils/app_colors.dart';
import '../../utils/text_styles.dart';
import '../widgets/auth_text_field.dart';
import '../widgets/role_selector.dart';
import 'forgot_password_screen.dart';


class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final LoginController controller = Get.put(LoginController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 40),
              Text(
                'Welcome Back',
                style: TextStyles.heading,
              ),
              const SizedBox(height: 8),
              Text(
                'We are happy to see you again! To use your account, please sign in',
                style: TextStyles.bodyText,
              ),
              const SizedBox(height: 32),

              // Role Selector
              Obx(() => RoleSelector(
                selectedRole: controller.selectedRole.value,
                onSelect: controller.selectRole,
              )),

              const SizedBox(height: 24),
              AuthTextField(
                controller: controller.emailController,
                hintText: 'Enter your email',
                prefixIcon: Icons.email,
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 16),
              Obx(() => AuthTextField(
                controller: controller.passwordController,
                hintText: 'Enter your password',
                prefixIcon: Icons.lock,
                obscureText: controller.isPasswordHidden.value,
                suffixIcon: IconButton(
                  icon: Icon(
                    controller.isPasswordHidden.value
                        ? Icons.visibility_off
                        : Icons.visibility,
                    color: AppColors.grey,
                  ),
                  onPressed: controller.togglePasswordVisibility,
                ),
              )),
              const SizedBox(height: 8),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () => Get.to(()=>ForgotPasswordScreen()),
                  child: Text(
                    'Forgot password?',
                    style: TextStyles.bodyText.copyWith(
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Obx(() => SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: controller.isLoading.value ? null : controller.login,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: controller.isLoading.value
                      ? const CircularProgressIndicator(color: Colors.white)
                      : Text(
                    'Sign In',
                    style: TextStyles.buttonText,
                  ),
                ),
              )),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Don\'t have an account? ',
                    style: TextStyles.bodyText,
                  ),
                  TextButton(
                    onPressed: () => Get.to(() => SignUpView()),
                    child: Text(
                      'Sign up',
                      style: TextStyles.bodyText.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/signup_controller.dart';
import '../widgets/custom_textfield.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_checkbox.dart';
import '../utils/app_colors.dart';
import '../utils/screen_size.dart';

class SignUpView extends StatelessWidget {
  const SignUpView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SignUpController());
    final height = ScreenSize.height(context);
    final width = ScreenSize.width(context);

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: width * 0.06),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back),
                    onPressed: () => Get.back(), // Navigates back to previous screen
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(), // Removes extra padding
                  ),
                  const SizedBox(width: 8), // Add some spacing
                  Text(
                    "Sign up",
                    style: TextStyle(
                      fontSize: width * 0.065,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              SizedBox(height: height * 0.005),
              Text(
                "Please sign up first to enjoy live shopping",
                style: TextStyle(
                  fontSize: width * 0.035,
                  color: Colors.grey,
                ),
              ),
              SizedBox(height: height * 0.03),

              CustomTextField(
                controller: controller.firstNameController,
                hintText: "Enter your first Name",
                icon: Icons.person_outline,
              ),
              SizedBox(height: height * 0.015),

              CustomTextField(
                controller: controller.lastNameController,
                hintText: "Enter your last name",
                icon: Icons.person_outline,
              ),
              SizedBox(height: height * 0.015),

              CustomTextField(
                controller: controller.emailController,
                hintText: "Enter your email",
                icon: Icons.email_outlined,
              ),
              SizedBox(height: height * 0.015),

              Obx(() => CustomTextField(
                controller: controller.passwordController,
                hintText: "Enter your password",
                icon: Icons.lock_outline,
                obscureText: controller.isPasswordHidden.value,
                suffixIcon: IconButton(
                  icon: Icon(
                    controller.isPasswordHidden.value
                        ? Icons.visibility_off
                        : Icons.visibility,
                    color: Colors.grey,
                  ),
                  onPressed: controller.togglePasswordVisibility,
                ),
              )),
              SizedBox(height: height * 0.015),

              // Phone Number
              CustomTextField(
                controller: controller.phoneController,
                hintText: "Enter your phone number",
                icon: Icons.flag,
              ),
              SizedBox(height: height * 0.025),

              Text(
                "Shipping Address",
                style: TextStyle(
                  fontSize: width * 0.045,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: height * 0.015),

              CustomTextField(
                controller: controller.addressController,
                hintText: "Street address",
              ),
              SizedBox(height: height * 0.015),

              CustomTextField(
                controller: controller.cityController,
                hintText: "City name",
              ),
              SizedBox(height: height * 0.015),

              Row(
                children: [
                  Expanded(
                    child: CustomTextField(
                      controller: controller.stateController,
                      hintText: "State",
                    ),
                  ),
                  SizedBox(width: width * 0.025),
                  Expanded(
                    child: CustomTextField(
                      controller: controller.zipController,
                      hintText: "Zip code",
                    ),
                  ),
                ],
              ),
              SizedBox(height: height * 0.02),

              // Terms Checkbox
              Obx(() => CustomCheckbox(
                value: controller.isTermsAccepted.value,
                onChanged: controller.toggleTerms,
                text: "I accept all terms & conditions",
              )),
              SizedBox(height: height * 0.025),

              // Sign Up Button
              Obx(() => CustomButton(
                text: "Sign Up",
                isEnabled: controller.isTermsAccepted.value,
                onPressed: controller.isTermsAccepted.value ? controller.signUp : null,
                navigateToLoginAfterAction: true, // Add this parameter
              )),
              SizedBox(height: height * 0.03),

              Center(
                child: Text.rich(
                  TextSpan(
                    text: "Have an account? ",
                    style: TextStyle(color: Colors.grey),
                    children: [
                      TextSpan(
                        text: "Sign in",
                        style: TextStyle(
                          color: AppColors.primaryPurple,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

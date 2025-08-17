import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../utils/app_colors.dart';
import '../views/login_screen.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isEnabled;
  final bool navigateToLoginAfterAction;
  final double? width;
  final double? height;
  final Color? color;

  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isEnabled = true,
    this.navigateToLoginAfterAction = false,
    this.width,
    this.height = 50,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: isEnabled ? AppColors.primaryPurple : Colors.grey.shade300,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        onPressed: () {
          if (onPressed != null) {
            onPressed!(); // Execute the provided callback
            if (navigateToLoginAfterAction) {
              // Navigate to login after a short delay to allow signup to complete
              Future.delayed(const Duration(milliseconds: 500), () {
                Get.offAll(() =>  LoginScreen());
              });
            }
          }
        },
        child: Text(
          text,
          style: TextStyle(
            color: isEnabled ? Colors.white : Colors.grey.shade600,
          ),
        ),
      ),
    );
  }
}
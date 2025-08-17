import 'package:flutter/material.dart';
import '../utils/app_colors.dart';

class CustomCheckbox extends StatelessWidget {
  final bool value;
  final ValueChanged<bool?> onChanged;
  final String text;

  const CustomCheckbox({
    super.key,
    required this.value,
    required this.onChanged,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Checkbox(
          value: value,
          onChanged: onChanged,
          activeColor: AppColors.primaryPurple,
        ),
        Expanded(
          child: Text.rich(
            TextSpan(
              text: text,
              style: const TextStyle(color: Colors.black87),
              children: [
                TextSpan(
                  text: " ",
                  style: TextStyle(color: AppColors.primaryPurple),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

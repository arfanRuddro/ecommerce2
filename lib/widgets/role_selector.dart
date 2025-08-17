import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/text_styles.dart';

class RoleSelector extends StatelessWidget {
  final String selectedRole;
  final Function(String) onSelect;

  const RoleSelector({
    super.key,
    required this.selectedRole,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      decoration: BoxDecoration(
        color: AppColors.lightGrey,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () => onSelect('buyer'),
              child: Container(
                decoration: BoxDecoration(
                  color: selectedRole == 'buyer'
                      ? AppColors.primary
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(8),
                ),
                alignment: Alignment.center,
                child: Text(
                  'Buyer',
                  style: selectedRole == 'buyer'
                      ? TextStyles.buttonText
                      : TextStyles.bodyText,
                ),
              ),
            ),
          ),
          Expanded(
            child: GestureDetector(
              onTap: () => onSelect('seller'),
              child: Container(
                decoration: BoxDecoration(
                  color: selectedRole == 'seller'
                      ? AppColors.primary
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(8),
                ),
                alignment: Alignment.center,
                child: Text(
                  'Seller',
                  style: selectedRole == 'seller'
                      ? TextStyles.buttonText
                      : TextStyles.bodyText,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
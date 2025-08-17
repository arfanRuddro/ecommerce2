import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/onboarding_controller.dart';
import '../../utils/app_colors.dart';
import '../../utils/text_styles.dart';
import '../widgets/onboarding_indicator.dart';
import '../widgets/onboarding_page.dart';


class OnboardingScreen extends StatelessWidget {
  OnboardingScreen({super.key});

  final OnboardingController controller = Get.put(OnboardingController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: controller.pageController,
                itemCount: controller.onboardingItems.length,
                onPageChanged: (index) => controller.currentPage.value = index,
                itemBuilder: (context, index) {
                  final item = controller.onboardingItems[index];
                  return OnboardingPage(
                    title: item.title,
                    description: item.description,
                    imagePath: item.imagePath,
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  Obx(() => OnboardingIndicator(
                    currentIndex: controller.currentPage.value,
                    itemCount: controller.onboardingItems.length,
                  )),
                  const SizedBox(height: 32),
                  Obx(() {
                    final isLastPage = controller.currentPage.value ==
                        controller.onboardingItems.length - 1;
                    return SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: controller.nextPage,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        child: Text(
                          isLastPage ? "Get Started" : "Next",
                          style: TextStyles.buttonText,
                        ),
                      ),
                    );
                  }),
                  const SizedBox(height: 16),
                  Obx(() {
                    return controller.currentPage.value <
                        controller.onboardingItems.length - 1
                        ? TextButton(
                      onPressed: controller.skipOnboarding,
                      child: Text(
                        "Skip",
                        style: TextStyles.bodyText.copyWith(
                          color: AppColors.grey,
                        ),
                      ),
                    )
                        : const SizedBox.shrink();
                  }),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
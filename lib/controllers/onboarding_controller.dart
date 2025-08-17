import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../Assets/assets.dart';
import '../models/model.dart';
import '../views/login_screen.dart';
import '../views/signup_view.dart';


class OnboardingController extends GetxController {
  final RxInt currentPage = 0.obs;
  final PageController pageController = PageController();

  final List<OnboardingItem> onboardingItems = [
    OnboardingItem(
      title: "Shop What You See, Live!",
      description: "Experience shopping like never before. Join live shows, explore deals, and shop instantly.",
      imagePath: Assets.onboarding1,
    ),
    OnboardingItem(
      title: "Stream It. Love It. Buy It.",
      description: "Discover trending products in real-time. Tap, shop, and checkout—while the stream is still live.",
      imagePath: Assets.onboarding2,
    ),
    OnboardingItem(
      title: "Live Shopping. Real Deals.",
      description: "Join live shopping shows, discover unique finds, and make purchases on the go. It's shopping upgraded.",
      imagePath: Assets.onboarding3,
    ),
  ];

  void nextPage() {
    if (currentPage.value < onboardingItems.length - 1) {
      currentPage.value++;
      pageController.nextPage(
        duration: 300.milliseconds,
        curve: Curves.ease,
      );
    } else {
      Get.offAll(() => LoginScreen()); // Navigate to signup screen
    }
  }

  void skipOnboarding() {
    Get.offAll(() => LoginScreen());
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}

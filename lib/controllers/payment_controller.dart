import 'package:get/get.dart';

import '../views/payment_success_page.dart';

class PaymentController extends GetxController {
  // You can add any payment-related logic here if needed
  // For example, order tracking, etc.

  void navigateToHome() {
    Get.offAll(() => PaymentSuccessPage(),); // Assuming you have a home route defined
  }
}
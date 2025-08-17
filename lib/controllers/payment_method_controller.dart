import 'package:get/get.dart';
import '../models/payment_method_model.dart';

class PaymentMethodController extends GetxController {
  final RxList<PaymentMethod> paymentMethods = <PaymentMethod>[
    PaymentMethod(
      id: '1',
      type: 'Mastercard/VISA',
      lastFourDigits: '1241 2412 **** ****',
      isDefault: true,
    ),
    PaymentMethod(
      id: '2',
      type: 'PayPal',
      email: 'nathalie1975',
    ),
    PaymentMethod(
      id: '3',
      type: 'Cash on delivery',
    ),
  ].obs;

  final RxString selectedMethodId = ''.obs;

  @override
  void onInit() {
    super.onInit();
    // Set the first method as selected by default
    if (paymentMethods.isNotEmpty) {
      selectedMethodId.value = paymentMethods.first.id;
    }
  }

  void selectPaymentMethod(String id) {
    selectedMethodId.value = id;
  }

  void continueToNext() {
    if (selectedMethodId.isEmpty) {
      Get.snackbar('Error', 'Please select a payment method');
      return;
    }
    // Navigate to next page (e.g., order confirmation)
    Get.snackbar('Success', 'Payment method selected');
    // Get.toNamed(AppRoutes.ORDER_CONFIRMATION);
  }
}
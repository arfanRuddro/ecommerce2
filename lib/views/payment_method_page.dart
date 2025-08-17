import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:new_project/views/payment_success_page.dart';
import '../../controllers/payment_method_controller.dart';
import '../../widgets/payment_method_card.dart';

class PaymentMethodPage extends StatelessWidget {
  final PaymentMethodController controller = Get.put(PaymentMethodController());

  PaymentMethodPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Payment Method'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Select a payment method',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: Obx(
                    () => ListView.separated(
                  itemCount: controller.paymentMethods.length,
                  separatorBuilder: (context, index) => const Divider(height: 16),
                  itemBuilder: (context, index) {
                    final method = controller.paymentMethods[index];
                    return PaymentMethodCard(
                      method: method,
                      isSelected: controller.selectedMethodId.value == method.id,
                      onSelected: () => controller.selectPaymentMethod(method.id),
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  // Navigate back to home or order history
                  Get.offAll(() => PaymentSuccessPage(),);
                },
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text(
                  'Continue',
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ),
            const SizedBox(height: 8),
            TextButton(
              onPressed: () {
                // Navigate to add new card page
                // Get.toNamed(AppRoutes.ADD_NEW_CARD);
              },
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.add, size: 20),
                  SizedBox(width: 8),
                  Text('Add New Card'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
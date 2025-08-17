import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../models/payment_method_model.dart';
import 'home_screen.dart';

class PaymentSuccessPage extends StatelessWidget {
  final PaymentMethod? paymentMethod;

  // Constructor for direct navigation
  const PaymentSuccessPage({super.key, this.paymentMethod});

  // Constructor for named route navigation
  PaymentSuccessPage.fromArguments({super.key}) :
        paymentMethod = Get.arguments?['paymentMethod'];

  @override
  Widget build(BuildContext context) {
    // Use the appropriate constructor based on your navigation method
    final method = paymentMethod ?? Get.arguments?['paymentMethod'];

    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.check_circle,
                color: Colors.green,
                size: 100,
              ),
              const SizedBox(height: 20),
              const Text(
                'Payment Successful!',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              if (method != null) ...[
                Text(
                  'Paid with ${method.type}',
                  style: const TextStyle(fontSize: 18),
                ),
                const SizedBox(height: 8),
                if (method.lastFourDigits != null)
                  Text(
                    'Card: ${method.lastFourDigits}',
                    style: const TextStyle(fontSize: 16),
                  ),
                const SizedBox(height: 24),
              ],
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    // Navigate back to home or order history
                    Get.offAll(() => HomePage(),);
                  },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    'Back to Home',
                    style: TextStyle(fontSize: 18),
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
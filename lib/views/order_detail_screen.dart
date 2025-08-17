import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/order_controller.dart';
import '../widgets/order_detail_card.dart';

class OrderDetailScreen extends StatelessWidget {
  final OrderController controller = Get.put(OrderController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Order Details'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Obx(() => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            OrderDetailCard(order: controller.currentOrder.value),
            const SizedBox(height: 24),

            // Shipping address section
            Text(
              'Shipping Address',
              style: Get.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    controller.currentOrder.value.shippingAddress,
                    style: Get.textTheme.bodyLarge,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    controller.currentOrder.value.phone,
                    style: Get.textTheme.bodyLarge,
                  ),
                ],
              ),
            ),
          ],
        )),
      ),
    );
  }
}
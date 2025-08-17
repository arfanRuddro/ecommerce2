import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../models/order_model.dart';

class OrderDetailCard extends StatelessWidget {
  final Order order;

  const OrderDetailCard({Key? key, required this.order}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Order number row
            _buildDetailRow(
              title: 'Order Number',
              value: order.orderNumber,
              titleStyle: Get.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),

            // Product information
            Text(
              order.productName,
              style: Get.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),

            // Quantity and size
            _buildDetailRow(
              title: 'Item: ${order.quantity}',
              value: 'Size: ${order.size}',
              valueStyle: Get.textTheme.bodyMedium,
            ),
            const SizedBox(height: 8),

            // Description
            Text(
              'Premium Quality - stylish new T Shirt',
              style: Get.textTheme.bodySmall?.copyWith(
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 8),

            // Price
            Text(
              'Price: \$${order.price}',
              style: Get.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: Colors.green[700],
              ),
            ),
            const SizedBox(height: 16),

            // Tracking section
            _buildTrackingSection(),
            const SizedBox(height: 16),

            // Track button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Get.toNamed("Routes.TRACK_ORDER"),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text('Track Now'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTrackingSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Tracking Number',
          style: Get.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          order.trackingNumber,
          style: Get.textTheme.bodyLarge,
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Text(
              'First Mile 3PL',
              style: Get.textTheme.bodyMedium,
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.blue[50],
                borderRadius: BorderRadius.circular(4),
                border: Border.all(color: Colors.blue[100]!),
              ),
              child: Text(
                'BD-DEX',
                style: TextStyle(
                  color: Colors.blue[700],
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          'LM-TEJ-190955-Md.lmran3',
          style: Get.textTheme.bodyMedium,
        ),
      ],
    );
  }

  Widget _buildDetailRow({
    required String title,
    required String value,
    TextStyle? titleStyle,
    TextStyle? valueStyle,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: titleStyle ?? Get.textTheme.bodyMedium,
        ),
        Text(
          value,
          style: valueStyle ?? Get.textTheme.bodyMedium,
        ),
      ],
    );
  }
}
import 'package:flutter/material.dart';

class OrderActivityItem extends StatelessWidget {
  final String orderId;
  final String itemNumber;
  final VoidCallback onReviewPressed;

  const OrderActivityItem({
    required this.orderId,
    required this.itemNumber,
    required this.onReviewPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(orderId, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            Text('Item : $itemNumber'),
            const SizedBox(height: 16),
            Align(
              alignment: Alignment.centerRight,
              child: OutlinedButton(
                onPressed: onReviewPressed,
                child: const Text('Give a review'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
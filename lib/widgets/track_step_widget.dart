import 'package:flutter/material.dart';

import '../models/order_model.dart';

class TrackStepWidget extends StatelessWidget {
  final OrderStatus status;

  const TrackStepWidget({required this.status});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildStatusIndicator(),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                status.status,
                style: TextStyle(
                  fontWeight: status.isActive ? FontWeight.bold : FontWeight.normal,
                  color: status.isActive ? Colors.blue : Colors.black,
                ),
              ),
              const SizedBox(height: 4),
              Text('${status.date}, ${status.time}'),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStatusIndicator() {
    if (status.isActive) {
      return Container(
        padding: const EdgeInsets.all(2),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: Colors.blue, width: 2),
        ),
        child: const Icon(Icons.circle, color: Colors.blue, size: 16),
      );
    }
    return Icon(
      status.isCompleted ? Icons.check_circle : Icons.circle,
      color: status.isCompleted ? Colors.green : Colors.grey,
      size: 20,
    );
  }
}
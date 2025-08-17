class Order {
  final String orderNumber;
  final String productName;
  final int quantity;
  final String size;
  final double price;
  final String trackingNumber;
  final String shippingAddress;
  final String phone;

  Order({
    required this.orderNumber,
    required this.productName,
    required this.quantity,
    required this.size,
    required this.price,
    required this.trackingNumber,
    required this.shippingAddress,
    required this.phone,
  });
}

class OrderStatus {
  final String status;
  final String date;
  final String time;
  final bool isActive;
  final bool isCompleted;

  OrderStatus({
    required this.status,
    required this.date,
    required this.time,
    this.isActive = false,
    this.isCompleted = false,
  });
}
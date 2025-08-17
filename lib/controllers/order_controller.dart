import 'package:get/get.dart';

import '../models/order_model.dart';


class OrderController extends GetxController {
  var currentOrder = Order(
    orderNumber: 'ID215022145',
    productName: 'Exclusive half Sleeve T Shirt For Men',
    quantity: 3,
    size: 'XL',
    price: 150.0,
    trackingNumber: 'DEX-BDN-0102713603',
    shippingAddress: '4829 Hillcrest Avenue, Apt 3B',
    phone: '+122562222',
  ).obs;

  var orderStatuses = <OrderStatus>[
    OrderStatus(status: 'Order placed successfully', date: 'Dec 24', time: '12.30 PM', isCompleted: true),
    OrderStatus(status: 'Order viewed by seller', date: 'Dec 24', time: '04.30 PM', isCompleted: true),
    OrderStatus(status: 'Seller packaging your order', date: 'Dec 25', time: '08.00 AM', isCompleted: true),
    OrderStatus(status: 'Courier picked up your order', date: 'Dec 25', time: '08.00 AM', isCompleted: true),
    OrderStatus(status: 'Your order already in your city', date: 'Dec 25', time: '08.00 AM', isCompleted: true),
    OrderStatus(status: 'Order on the way to your place', date: 'Dec 25', time: '08.00 AM', isActive: true),
  ].obs;

  var activities = List.generate(5, (index) => 'ID215022145').obs;
}
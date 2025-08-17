import 'package:get/get.dart';
import '../models/cart_item_model.dart';

class CartController extends GetxController {
  final RxList<CartItem> cartItems = <CartItem>[
    CartItem(
      id: '1',
      name: 'Summer Dress',
      imagePath: "",
      imageUrl: 'https://via.placeholder.com/150?text=Summer+Dress',
      price: 49.99,
      quantity: 1,
      size: 'M',
      color: 'Blue',
    ),
    CartItem(
      id: '2',
      name: 'Sunglasses',
      imagePath: " ",
      imageUrl: 'https://via.placeholder.com/150?text=Sunglasses',
      price: 29.99,
      quantity: 2,
      size: 'One Size',
      color: 'Black',
    ),
  ].obs;

  RxDouble get subtotal => cartItems.fold(
      0.0, (sum, item) => sum + item.totalPrice).obs;

  void increaseQuantity(int index) {
    var item = cartItems[index];
    cartItems[index] = item.copyWith(quantity: item.quantity + 1);
    cartItems.refresh();
  }

  void decreaseQuantity(int index) {
    var item = cartItems[index];
    if (item.quantity > 1) {
      cartItems[index] = item.copyWith(quantity: item.quantity - 1);
      cartItems.refresh();
    }
  }

  void removeItem(int index) {
    cartItems.removeAt(index);
  }

  void checkout() {
    if (cartItems.isEmpty) {
      Get.snackbar("Error", "Your cart is empty");
      return;
    }
    // Navigate to checkout page
    Get.snackbar("Success", "Proceeding to checkout");
  }
}
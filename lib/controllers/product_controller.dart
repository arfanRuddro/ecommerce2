import 'package:get/get.dart';
import '../models/product_model.dart';

class ProductController extends GetxController {
  final Rx<Product> currentProduct = Product(
    id: '1',
    name: 'Adidas Samba OG',
    price: 124.00,
    stockLeft: 26,
    availableSizes: ['US 4', 'US 5', 'US 6', 'US 7', 'US 8', 'US 8.5', 'US 9', 'US 9.5', 'US 10', 'US 11'],
    description: 'Classic soccer-inspired sneakers with a soft leather upper',
    imageUrls: [
      'https://example.com/samba1.jpg',
      'https://example.com/samba2.jpg',
    ],
    originalPrice: 124.00,  // Fixed: Added missing required parameter
    salePrice: 99.99,       // Fixed: Added missing required parameter
  ).obs;

  final RxString selectedSize = ''.obs;

  void selectSize(String size) {
    selectedSize.value = size;
  }

  void addToCart() {
    if (selectedSize.isEmpty) {
      Get.snackbar('Error', 'Please select a size');
      return;
    }
    // Add to cart logic here
    Get.snackbar('Success', 'Added to cart');
  }
}
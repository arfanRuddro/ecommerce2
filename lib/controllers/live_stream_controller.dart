import 'package:get/get.dart';
import '../models/live_stream_model.dart';
import '../models/comment_model.dart';
import '../models/product_model.dart';

class LiveStreamController extends GetxController {
  final Rx<LiveStream> currentStream = LiveStream(
    id: '1',
    title: 'Live Sale',
    category: 'Fashion',
    storeName: 'Adidas Store',
    currentViewers: '2023 Viewers',
    duration: const Duration(hours: 5, minutes: 2, seconds: 34),
    comments: [
      Comment(
        id: '1',
        username: 'Friedan\'s Chiang',
        text: 'Is the price net?',
        timestamp: DateTime.now().subtract(const Duration(minutes: 2)),
      ),
      Comment(
        id: '2',
        username: 'Daria Keen',
        text: 'Please review ultrabecal 1',
        timestamp: DateTime.now().subtract(const Duration(minutes: 5)),
      ),
    ],
    featuredProduct: Product(
      id: '1',
      name: 'Adidas Samba QG',
      description: 'Cold.Rdy Xcity Reflective',
      originalPrice: 650,
      salePrice: 450,
      stockLeft: 25,
      availableSizes: ['US 2', 'US 5', 'US 6', 'US 7', 'US 8', 'US 8.5', 'US 9', 'US 9.5', 'US 10', 'US 11'],
      imageUrls: [
        'https://example.com/samba1.jpg',
        'https://example.com/samba2.jpg',
      ], price: 400,
    ),
    viewerCount: 2023,
    remainingTime: const Duration(minutes: 10),
    sellerMessage: 'Don\'t forget to follow and checkout guys...\n\nWhat do you think...',
  ).obs;

  final RxString newComment = ''.obs;
  final RxString selectedSize = ''.obs;

  void addComment(String text) {
    if (text.isEmpty) return;

    final comment = Comment(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      username: 'You',
      text: text,
      timestamp: DateTime.now(),
    );

    currentStream.update((stream) {
      stream?.comments.insert(0, comment);
    });

    newComment.value = '';
  }

  void selectSize(String size) {
    selectedSize.value = size;
  }
}
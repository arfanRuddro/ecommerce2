import 'package:get/get.dart';
import '../models/live_stream_model.dart';
import '../models/product_model.dart';

class HomeController extends GetxController {
  final RxList<LiveStream> liveStreams = <LiveStream>[
    LiveStream(
      id: '1',
      title: "Summer Fashion Collection",
      category: "Fashion Forward",
      storeName: "Adidas Store",
      currentViewers: "2023 Viewers",
      duration: const Duration(hours: 5, minutes: 2, seconds: 34),
      comments: [],
      featuredProduct: Product(
        id: '1',
        name: 'Adidas Samba QG',
        description: 'Classic sneakers',
        originalPrice: 120.00,
        salePrice: 99.99,
        stockLeft: 25,
        availableSizes: ['US 7', 'US 8', 'US 9'],
        imageUrls: ['https://example.com/samba.jpg'], price: 400,
      ),
      viewerCount: 2023,
      remainingTime: const Duration(minutes: 30),
      sellerMessage: 'New summer collection available!',
    ),
    LiveStream(
      id: '2',
      title: "Winter Collection Preview",
      category: "Seasonal Fashion",
      storeName: "Nike Store",
      currentViewers: "1542 Viewers",
      duration: const Duration(hours: 2, minutes: 30, seconds: 15),
      comments: [],
      featuredProduct: Product(
        id: '2',
        name: 'Nike Air Force 1',
        description: 'Iconic white sneakers',
        originalPrice: 110.00,
        salePrice: 89.99,
        stockLeft: 15,
        availableSizes: ['US 7', 'US 8', 'US 9'],
        imageUrls: ['https://example.com/airforce.jpg'], price: 300,
      ),
      viewerCount: 1542,
      remainingTime: const Duration(minutes: 45),
      sellerMessage: 'Winter collection coming soon!',
    ),
  ].obs;

  final RxList<String> categories = <String>[
    "Live Streams",
    "Trending",
    "Fashion",
    "Watch now",
    "Home",
  ].obs;

  final RxInt selectedCategoryIndex = 0.obs;

  void selectCategory(int index) {
    selectedCategoryIndex.value = index;
  }
}
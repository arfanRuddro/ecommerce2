import 'package:get/get.dart';
import '../models/live_stream_model.dart';
import '../models/product_model.dart';

class SearchController extends GetxController {
  final searchQuery = ''.obs;
  final recentSearches = <String>[].obs;
  final searchResults = <Product>[].obs;
  final recommendedStreams = <LiveStream>[].obs;

  // Declare as late since we'll initialize them in onInit
  late final List<Product> dummyProducts;
  late final List<LiveStream> dummyLiveStreams;

  @override
  void onInit() {
    super.onInit();
    _initializeDummyData();
    loadRecentSearches();
    loadRecommendedStreams();
  }

  void _initializeDummyData() {
    // Initialize products first
    dummyProducts = [
      Product(
        id: '1',
        name: 'Adidas Samba OG',
        description: 'Classic white sneakers with gum sole',
        originalPrice: 120.00,
        salePrice: 99.99,
        stockLeft: 25,
        availableSizes: ['US 7', 'US 8', 'US 9', 'US 10'],
        imageUrls: [
          'https://example.com/samba1.jpg',
          'https://example.com/samba2.jpg',
        ], price: 100,
      ),
      Product(
        id: '2',
        name: 'Adidas Yeezy Boost 350',
        description: 'Popular Yeezy model in various colors',
        originalPrice: 220.00,
        salePrice: 199.99,
        stockLeft: 10,
        availableSizes: ['US 8', 'US 9', 'US 10', 'US 11'],
        imageUrls: [
          'https://example.com/yeezy1.jpg',
          'https://example.com/yeezy2.jpg',
        ], price: 200,
      ),
    ];

    // Then initialize streams that reference products
    dummyLiveStreams = [
      LiveStream(
        id: '1',
        title: 'Summer Collection',
        category: 'Fashion',
        storeName: 'Adidas Official',
        currentViewers: '1542 Viewers',
        duration: const Duration(hours: 1, minutes: 23, seconds: 45),
        comments: [],
        featuredProduct: dummyProducts[0], // Now safely references initialized product
        viewerCount: 1542,
        remainingTime: const Duration(minutes: 30),
        sellerMessage: 'Check out our new collection!',
        isLive: true,
      ),
    ];
  }

  void updateSearchQuery(String query) {
    searchQuery.value = query;
    if (query.isNotEmpty) {
      searchProducts();
    } else {
      searchResults.clear();
    }
  }

  void searchProducts() {
    searchResults.assignAll(dummyProducts.where((product) =>
    product.name.toLowerCase().contains(searchQuery.value.toLowerCase()) ||
        product.description.toLowerCase().contains(searchQuery.value.toLowerCase())
    ).toList());
  }

  void loadRecommendedStreams() {
    recommendedStreams.assignAll(dummyLiveStreams);
  }

  void loadRecentSearches() {
    recentSearches.assignAll([
      'Adidas',
      'Adidas Samba',
      'Adidas Yeezy',
      'Adidas Ultraboost',
      'Adidas Tracksuit'
    ]);
  }

  void addToRecentSearches(String query) {
    if (!recentSearches.contains(query)) {
      recentSearches.insert(0, query);
      if (recentSearches.length > 5) {
        recentSearches.removeLast();
      }
    }
  }
}
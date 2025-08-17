class Product {
  final String id;
  final String name;
  final String description;
  final double originalPrice;
  final double salePrice;
  final int stockLeft;

  final List<String> availableSizes;
  final List<String> imageUrls;

  final double price;






  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.originalPrice,
    required this.salePrice,
    required this.stockLeft,
    required this.availableSizes,
    required this.imageUrls,

    required this.price,

  });

  double get discountPercentage => ((originalPrice - salePrice) / originalPrice * 100).roundToDouble();
}
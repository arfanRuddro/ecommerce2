class CartItem {
  final String id;
  final String name;
  final String imageUrl;
  final double price;
  final int quantity;
  final String size;
  final String color;

  final String? imagePath;

  CartItem({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.price,
    this.quantity = 1,
    required this.size,
    required this.imagePath,
    required this.color,
  });

  double get totalPrice => price * quantity;

  CartItem copyWith({
    int? quantity,
    String? size,
    String? color,
  }) {
    return CartItem(
      id: id,
      name: name,
      imagePath: imagePath,
      imageUrl: imageUrl,
      price: price,
      quantity: quantity ?? this.quantity,
      size: size ?? this.size,
      color: color ?? this.color,
    );
  }
}
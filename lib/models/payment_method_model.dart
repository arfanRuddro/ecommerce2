class PaymentMethod {
  final String id;
  final String type;
  final String? lastFourDigits;
  final String? email;
  final bool isDefault;

  PaymentMethod({
    required this.id,
    required this.type,
    this.lastFourDigits,
    this.email,
    this.isDefault = false,
  });
}
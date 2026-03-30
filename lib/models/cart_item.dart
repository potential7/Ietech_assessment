import 'package:ietech_test/models/salon.dart';

class CartItem {
  final Salon product;
  int quantity;

  CartItem({required this.product, this.quantity = 1});

  Map<String, dynamic> toJson() {
    return {'productId': product.id, 'quantity': quantity};
  }

  factory CartItem.fromJson(Map<String, dynamic> json) {
    final String productId = json['productId'];

    final Salon product = dummySalons.firstWhere(
      (p) => p.id == productId,
      orElse: () => dummySalons.first,
    );

    return CartItem(product: product, quantity: json['quantity'] ?? 1);
  }
}

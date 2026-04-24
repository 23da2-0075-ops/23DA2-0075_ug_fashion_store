import 'product.dart';

class CartItem {
  final String id;
  final Product product;
  final String selectedSize;
  int quantity;

  CartItem({
    required this.id,
    required this.product,
    required this.selectedSize,
    required this.quantity,
  });

  double get totalPrice => product.price * quantity;

  double get totalDiscount => (product.originalPrice - product.price) * quantity;
}

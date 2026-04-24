import 'cart_item.dart';

class Order {
  final String orderId;
  final String userId;
  final List<CartItem> items;
  final String deliveryAddress;
  final String phoneNumber;
  final double subtotal;
  final double discount;
  final double shippingFee;
  final double total;
  final String paymentMethod;
  final String status; // pending, completed, cancelled
  final DateTime orderDate;
  final DateTime estimatedDelivery;

  Order({
    required this.orderId,
    required this.userId,
    required this.items,
    required this.deliveryAddress,
    required this.phoneNumber,
    required this.subtotal,
    required this.discount,
    required this.shippingFee,
    required this.total,
    required this.paymentMethod,
    required this.status,
    required this.orderDate,
    required this.estimatedDelivery,
  });
}

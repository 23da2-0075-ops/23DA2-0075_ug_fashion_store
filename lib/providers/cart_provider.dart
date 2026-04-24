import 'package:flutter/material.dart';
import 'package:ug_fashion_store/models/cart_item.dart';
import 'package:ug_fashion_store/models/product.dart';

class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => _items;

  int get itemCount => _items.length;

  double get subtotal {
    return _items.fold(0.0, (sum, item) => sum + item.totalPrice);
  }

  double get totalDiscount {
    return _items.fold(0.0, (sum, item) => sum + item.totalDiscount);
  }

  double get total {
    return subtotal - totalDiscount + shippingFee;
  }

  double get shippingFee {
    return subtotal > 5000 ? 0 : 500;
  }

  void addToCart(Product product, String size) {
    final existingIndex = _items.indexWhere(
      (item) => item.product.id == product.id && item.selectedSize == size,
    );

    if (existingIndex >= 0) {
      _items[existingIndex].quantity++;
    } else {
      _items.add(
        CartItem(
          id: DateTime.now().toString(),
          product: product,
          selectedSize: size,
          quantity: 1,
        ),
      );
    }
    notifyListeners();
  }

  void removeFromCart(String itemId) {
    _items.removeWhere((item) => item.id == itemId);
    notifyListeners();
  }

  void updateQuantity(String itemId, int quantity) {
    final index = _items.indexWhere((item) => item.id == itemId);
    if (index >= 0) {
      if (quantity <= 0) {
        removeFromCart(itemId);
      } else {
        _items[index].quantity = quantity;
        notifyListeners();
      }
    }
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}

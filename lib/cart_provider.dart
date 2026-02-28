import 'package:flutter/material.dart';
import 'package:laundry_app/models/cart_item.dart';

class CartProvider with ChangeNotifier {
  final Map<String, CartItem> _items = {};
  int deliveryCharge = 0;

  Map<String, CartItem> get items => _items;

  int get totalItems =>
      _items.values.fold(0, (sum, item) => sum + item.quantity);

  int get itemsTotal =>
      _items.values.fold(0, (sum, item) => sum + item.price * item.quantity);

  int get totalAmount => itemsTotal + deliveryCharge;

  void addItem(String name, int price) {
    if (_items.containsKey(name)) {
      _items[name]!.quantity++;
    } else {
      _items[name] = CartItem(name: name, price: price);
    }
    notifyListeners();
  }

  void setDelivery(int charge) {
    deliveryCharge = charge;
    notifyListeners();
  }

  void clearCart() {
    _items.clear();
    deliveryCharge = 0;
    notifyListeners();
  }
}
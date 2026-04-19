import 'dart:convert';
import 'package:flutter/material.dart';
import '../models/models.dart';
import '../services/database_service.dart';

class CartProvider with ChangeNotifier {
  final List<CartItem> _items = [];
  List<CartItem> get items => _items;

  void addToCart(CartItem item) {
    _items.add(item);
    notifyListeners();
  }

  void removeFromCart(int index) {
    _items.removeAt(index);
    notifyListeners();
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }

  double get totalAmount {
    return _items.fold(0, (sum, item) => sum + item.totalPrice);
  }

  Future<void> sendToKitchen() async {
    if (_items.isEmpty) return;
    
    final itemsData = _items.map((e) => {
      'name': e.item.name,
      'qty': e.quantity,
      'size': e.selectedSize,
      'addons': e.selectedAddons,
    }).toList();

    final order = KitchenOrder(
      itemsJson: jsonEncode(itemsData),
      timestamp: DateTime.now(),
    );

    await DatabaseService().saveOrder(order);
    clearCart();
  }
}

class AuthProvider with ChangeNotifier {
  bool _isLoggedIn = false;
  String? _currentUser;

  bool get isLoggedIn => _isLoggedIn;
  String? get currentUser => _currentUser;

  bool login(String username, String password) {
    if (username == 'arjun' && password == '123') {
      _isLoggedIn = true;
      _currentUser = 'Admin';
      notifyListeners();
      return true;
    } else if (username == 'kitchen' && password == '123') {
      _isLoggedIn = true;
      _currentUser = 'Kitchen';
      notifyListeners();
      return true;
    }
    return false;
  }

  void logout() {
    _isLoggedIn = false;
    _currentUser = null;
    notifyListeners();
  }
}

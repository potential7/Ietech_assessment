import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:ietech_test/models/salon.dart';
import 'package:ietech_test/models/cart_item.dart';

class CartProvider with ChangeNotifier {
  Map<String, CartItem> _items = {};

  Map<String, CartItem> get items => _items;

  int get itemCount {
    return _items.values.fold(0, (sum, item) => sum + item.quantity);
  }

  double get totalAmount {
    return _items.values.fold(
      0.0,
      (sum, item) => sum + (item.product.price * item.quantity),
    );
  }

  CartProvider() {
    _loadFromPrefs();
  }

  void addItem(Salon product) {
    if (_items.containsKey(product.id)) {
      _items.update(
        product.id,
        (existingItem) => CartItem(
          product: existingItem.product,
          quantity: existingItem.quantity + 1,
        ),
      );
    } else {
      _items.putIfAbsent(
        product.id,
        () => CartItem(product: product, quantity: 1),
      );
    }
    notifyListeners();
    _saveToPrefs();
  }

  void removeItem(String productId) {
    _items.remove(productId);
    notifyListeners();
    _saveToPrefs();
  }

  void decreaseQuantity(String productId) {
    if (!_items.containsKey(productId)) return;
    if (_items[productId]!.quantity > 1) {
      _items.update(
        productId,
        (existingItem) => CartItem(
          product: existingItem.product,
          quantity: existingItem.quantity - 1,
        ),
      );
    } else {
      _items.remove(productId);
    }
    notifyListeners();
    _saveToPrefs();
  }

  void clear() {
    _items = {};
    notifyListeners();
    _saveToPrefs();
  }

  Future<void> _saveToPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final itemsList = _items.values.map((item) => item.toJson()).toList();
    final jsonString = json.encode(itemsList);
    await prefs.setString('cart_data', jsonString);
  }

  Future<void> _loadFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    if (!prefs.containsKey('cart_data')) return;

    final jsonString = prefs.getString('cart_data');
    if (jsonString != null) {
      final List<dynamic> jsonList = json.decode(jsonString);
      final loadedItems = <String, CartItem>{};
      for (var jsonItem in jsonList) {
        final item = CartItem.fromJson(jsonItem);
        loadedItems[item.product.id] = item;
      }
      _items = loadedItems;
      notifyListeners();
    }
  }
}

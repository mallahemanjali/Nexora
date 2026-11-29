import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/cart_item.dart';
import '../models/product.dart';

class CartProvider extends ChangeNotifier {
  static const String _storageKey = 'nexora_cart_items';
  final Map<String, CartItem> _items = {};

  CartProvider() {
    _loadFromPreferences();
  }

  Map<String, CartItem> get items => {..._items};

  int get itemCount => _items.length;

  int get totalQuantity =>
      _items.values.fold(0, (sum, item) => sum + item.quantity);

  double get subtotal =>
      _items.values.fold(0.0, (sum, item) => sum + item.totalPrice);

  double get shippingFee {
    if (subtotal == 0) return 0.0;
    return subtotal >= 2000 ? 0.0 : 99.0;
  }

  double get totalAmount => subtotal + shippingFee;

  bool isInCart(String productId) => _items.containsKey(productId);

  int getQuantity(String productId) => _items[productId]?.quantity ?? 0;

  void addItem(Product product) {
    if (_items.containsKey(product.id)) {
      _items[product.id]!.quantity += 1;
    } else {
      _items[product.id] = CartItem(product: product, quantity: 1);
    }
    notifyListeners();
    _saveToPreferences();
  }

  void increaseQuantity(String productId) {
    if (_items.containsKey(productId)) {
      _items[productId]!.quantity += 1;
      notifyListeners();
      _saveToPreferences();
    }
  }

  void decreaseQuantity(String productId) {
    if (!_items.containsKey(productId)) return;
    if (_items[productId]!.quantity > 1) {
      _items[productId]!.quantity -= 1;
    } else {
      _items.remove(productId);
    }
    notifyListeners();
    _saveToPreferences();
  }

  void removeItem(String productId) {
    if (_items.containsKey(productId)) {
      _items.remove(productId);
      notifyListeners();
      _saveToPreferences();
    }
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
    _saveToPreferences();
  }

  Future<void> _saveToPreferences() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final itemsJson = _items.values.map((item) => item.toJson()).toList();
      await prefs.setString(_storageKey, jsonEncode(itemsJson));
    } catch (e) {
      debugPrint('Error saving cart to preferences: $e');
    }
  }

  Future<void> _loadFromPreferences() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final savedData = prefs.getString(_storageKey);
      if (savedData != null) {
        final List<dynamic> decoded = jsonDecode(savedData) as List<dynamic>;
        _items.clear();
        for (final itemJson in decoded) {
          final item = CartItem.fromJson(itemJson as Map<String, dynamic>);
          _items[item.product.id] = item;
        }
        notifyListeners();
      }
    } catch (e) {
      debugPrint('Error loading cart from preferences: $e');
    }
  }
}

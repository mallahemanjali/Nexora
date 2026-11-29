import 'dart:convert';
import 'dart:math';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/cart_item.dart';
import '../models/order_model.dart';
import '../data/dummy_products.dart';

class OrderProvider extends ChangeNotifier {
  static const String _storageKey = 'nexora_orders_list';
  final List<OrderModel> _orders = [];

  OrderProvider() {
    _loadFromPreferences();
  }

  List<OrderModel> get orders => List.unmodifiable(_orders);

  int get orderCount => _orders.length;

  OrderModel? getOrderById(String orderId) {
    try {
      return _orders.firstWhere((o) => o.orderId == orderId);
    } catch (_) {
      return null;
    }
  }

  String _generateOrderId() {
    final random = Random();
    final randomNum = 100000 + random.nextInt(900000);
    final timestamp = DateTime.now().millisecondsSinceEpoch.toString().substring(8);
    return 'NEX-$timestamp-$randomNum';
  }

  Future<OrderModel> placeOrder({
    required List<CartItem> items,
    required double totalAmount,
    required double subtotal,
    required double shippingFee,
    required String paymentMethod,
    required String customerName,
    required String customerPhone,
    required String deliveryAddress,
  }) async {
    final order = OrderModel(
      orderId: _generateOrderId(),
      items: List.from(items),
      totalAmount: totalAmount,
      subtotal: subtotal,
      shippingFee: shippingFee,
      paymentMethod: paymentMethod,
      status: OrderStatus.placed,
      orderDate: DateTime.now(),
      customerName: customerName,
      customerPhone: customerPhone,
      deliveryAddress: deliveryAddress,
    );

    // Insert at beginning for reverse-chronological order
    _orders.insert(0, order);
    notifyListeners();
    await _saveToPreferences();

    return order;
  }

  Future<void> _saveToPreferences() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final ordersJson = _orders.map((order) => order.toJson()).toList();
      await prefs.setString(_storageKey, jsonEncode(ordersJson));
    } catch (e) {
      debugPrint('Error saving orders to preferences: $e');
    }
  }

  Future<void> _loadFromPreferences() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final savedData = prefs.getString(_storageKey);
      if (savedData != null) {
        final List<dynamic> decoded = jsonDecode(savedData) as List<dynamic>;
        _orders.clear();
        for (final item in decoded) {
          _orders.add(OrderModel.fromJson(item as Map<String, dynamic>));
        }
        notifyListeners();
      } else {
        // Seed with 1 initial sample order so My Orders screen demonstrates Placed/Processing/Delivered states immediately
        _seedInitialOrders();
      }
    } catch (e) {
      debugPrint('Error loading orders: $e');
      _seedInitialOrders();
    }
  }

  void _seedInitialOrders() {
    if (_orders.isEmpty) {
      final sampleOrder = OrderModel(
        orderId: 'NEX-7729-108234',
        items: [
          CartItem(product: DummyData.products[0], quantity: 1),
          CartItem(product: DummyData.products[4], quantity: 1),
        ],
        subtotal: 31989.0,
        shippingFee: 0.0,
        totalAmount: 31989.0,
        paymentMethod: 'UPI Payment',
        status: OrderStatus.delivered,
        orderDate: DateTime.now().subtract(const Duration(days: 3, hours: 4)),
        customerName: 'Hemanjali',
        customerPhone: '+91 9876543210',
        deliveryAddress: 'Flat 402, Green Meadows, HITEC City, Hyderabad, 500081',
      );
      _orders.add(sampleOrder);
      notifyListeners();
      _saveToPreferences();
    }
  }
}

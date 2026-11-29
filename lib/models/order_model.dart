import 'cart_item.dart';

enum OrderStatus {
  placed,
  processing,
  delivered;

  String get label {
    switch (this) {
      case OrderStatus.placed:
        return 'Placed';
      case OrderStatus.processing:
        return 'Processing';
      case OrderStatus.delivered:
        return 'Delivered';
    }
  }

  static OrderStatus fromString(String val) {
    switch (val.toLowerCase()) {
      case 'processing':
        return OrderStatus.processing;
      case 'delivered':
        return OrderStatus.delivered;
      case 'placed':
      default:
        return OrderStatus.placed;
    }
  }
}

class OrderModel {
  final String orderId;
  final List<CartItem> items;
  final double totalAmount;
  final double subtotal;
  final double shippingFee;
  final String paymentMethod; // 'Cash on Delivery' or 'UPI Payment'
  final OrderStatus status;
  final DateTime orderDate;
  final String customerName;
  final String customerPhone;
  final String deliveryAddress;

  OrderModel({
    required this.orderId,
    required this.items,
    required this.totalAmount,
    required this.subtotal,
    this.shippingFee = 0.0,
    required this.paymentMethod,
    this.status = OrderStatus.placed,
    required this.orderDate,
    required this.customerName,
    required this.customerPhone,
    required this.deliveryAddress,
  });

  int get totalItemCount => items.fold(0, (sum, item) => sum + item.quantity);

  Map<String, dynamic> toJson() {
    return {
      'orderId': orderId,
      'items': items.map((e) => e.toJson()).toList(),
      'totalAmount': totalAmount,
      'subtotal': subtotal,
      'shippingFee': shippingFee,
      'paymentMethod': paymentMethod,
      'status': status.name,
      'orderDate': orderDate.toIso8601String(),
      'customerName': customerName,
      'customerPhone': customerPhone,
      'deliveryAddress': deliveryAddress,
    };
  }

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      orderId: json['orderId'] as String,
      items: (json['items'] as List<dynamic>)
          .map((e) => CartItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      totalAmount: (json['totalAmount'] as num).toDouble(),
      subtotal: (json['subtotal'] as num).toDouble(),
      shippingFee: (json['shippingFee'] as num?)?.toDouble() ?? 0.0,
      paymentMethod: json['paymentMethod'] as String,
      status: OrderStatus.fromString(json['status'] as String? ?? 'placed'),
      orderDate: DateTime.parse(json['orderDate'] as String),
      customerName: json['customerName'] as String? ?? 'Guest Customer',
      customerPhone: json['customerPhone'] as String? ?? '',
      deliveryAddress: json['deliveryAddress'] as String? ?? '',
    );
  }
}

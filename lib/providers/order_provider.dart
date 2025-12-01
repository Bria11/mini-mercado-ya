import 'package:flutter/foundation.dart';

class OrderItem {
  final String productId;
  final String productName;
  final double price;
  final int quantity;

  OrderItem({
    required this.productId,
    required this.productName,
    required this.price,
    required this.quantity,
  });

  double get subtotal => price * quantity;
}

class Order {
  final String id;
  final List<OrderItem> items;
  final double total;
  final DateTime createdAt;
  final String status;
  final bool isExpress;
  final int? etaMinutes;

  Order({
    required this.id,
    required this.items,
    required this.total,
    required this.createdAt,
    required this.status,
    this.isExpress = false,
    this.etaMinutes,
  });
}

class OrderProvider with ChangeNotifier {
  final List<Order> _orders = [];

  List<Order> get orders => _orders;

  void addOrder(Order order) {
    _orders.add(order);
    notifyListeners();
  }

  void updateOrderStatus(String orderId, String status) {
    final index = _orders.indexWhere((order) => order.id == orderId);
    if (index != -1) {
      _orders[index] = Order(
        id: _orders[index].id,
        items: _orders[index].items,
        total: _orders[index].total,
        createdAt: _orders[index].createdAt,
        status: status,
        isExpress: _orders[index].isExpress,
        etaMinutes: _orders[index].etaMinutes,
      );
      notifyListeners();
    }
  }

  List<Order> getExpressOrders() {
    return _orders.where((order) => order.isExpress).toList();
  }
}
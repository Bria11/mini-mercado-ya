class Order {
  final String id;
  final String userId;
  final List<OrderItem> items;
  final double total;
  final DateTime createdAt;
  final OrderStatus status;
  final bool isExpress;
  final int? etaMinutes;
  final String? deliveryAddress;

  Order({
    required this.id,
    required this.userId,
    required this.items,
    required this.total,
    required this.createdAt,
    required this.status,
    this.isExpress = false,
    this.etaMinutes,
    this.deliveryAddress,
  });

  int get totalItems => items.fold(0, (sum, item) => sum + item.quantity);
}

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

enum OrderStatus {
  pending,
  preparing,
  ready,
  onDelivery,
  delivered,
  cancelled
}
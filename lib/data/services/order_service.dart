/*import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/order.dart';

class OrderService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Stream<List<Order>> getExpressOrders() {
    try {
      return _firestore
          .collection('orders')
          .where('isExpress', isEqualTo: true)
          .where('status', whereIn: ['pending', 'preparing'])
          .snapshots()
          .map((snapshot) {
            final orders = <Order>[];
            for (final doc in snapshot.docs) {
              final data = doc.data();
              try {
                final order = Order(
                  id: doc.id,
                  userId: data?['userId']?.toString() ?? '',
                  items: _convertItems(data?['items'] ?? []),
                  total: (data?['total'] ?? 0.0).toDouble(),
                  createdAt: (data?['createdAt'] as Timestamp).toDate(),
                  status: _parseStatus(data?['status']?.toString() ?? 'pending'),
                  isExpress: data?['isExpress'] ?? false,
                  etaMinutes: data?['etaMinutes'] as int?,
                  deliveryAddress: data?['deliveryAddress']?.toString(),
                );
                orders.add(order);
              } catch (e) {
                print('Error converting order ${doc.id}: $e');
              }
            }
            return orders;
          });
    } catch (e) {
      print('Error in getExpressOrders: $e');
      return Stream.value([]);
    }
  }

  Future<void> updateOrderStatus(String orderId, OrderStatus status) async {
    try {
      await _firestore
          .collection('orders')
          .doc(orderId)
          .update({'status': _statusToString(status)});
    } catch (e) {
      print('Error updating order status: $e');
      rethrow;
    }
  }

  List<OrderItem> _convertItems(List<dynamic> itemsData) {
    final items = <OrderItem>[];
    for (final item in itemsData) {
      try {
        final itemMap = item as Map<String, dynamic>;
        final orderItem = OrderItem(
          productId: itemMap['productId']?.toString() ?? '',
          productName: itemMap['productName']?.toString() ?? '',
          price: (itemMap['price'] ?? 0.0).toDouble(),
          quantity: (itemMap['quantity'] ?? 1).toInt(),
        );
        items.add(orderItem);
      } catch (e) {
        print('Error converting order item: $e');
      }
    }
    return items;
  }

  OrderStatus _parseStatus(String status) {
    switch (status.toLowerCase()) {
      case 'preparing': return OrderStatus.preparing;
      case 'ready': return OrderStatus.ready;
      case 'ondelivery': return OrderStatus.onDelivery;
      case 'delivered': return OrderStatus.delivered;
      case 'cancelled': return OrderStatus.cancelled;
      default: return OrderStatus.pending;
    }
  }

  String _statusToString(OrderStatus status) {
    switch (status) {
      case OrderStatus.preparing: return 'preparing';
      case OrderStatus.ready: return 'ready';
      case OrderStatus.onDelivery: return 'onDelivery';
      case OrderStatus.delivered: return 'delivered';
      case OrderStatus.cancelled: return 'cancelled';
      default: return 'pending';
    }
  }
}
*/
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/order.dart';

class OrderService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Método simple para testear
  Future<void> testConnection() async {
    try {
      final snapshot = await _firestore.collection('orders').limit(1).get();
      print('✅ Conexión a Firestore exitosa');
    } catch (e) {
      print('❌ Error: $e');
    }
  }
}
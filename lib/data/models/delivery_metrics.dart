class DeliveryMetrics {
  final double averageDeliveryTime;
  final int ordersPerHour;
  final int totalOrdersToday;
  final int expressOrdersCount;

  DeliveryMetrics({
    required this.averageDeliveryTime,
    required this.ordersPerHour,
    required this.totalOrdersToday,
    required this.expressOrdersCount,
  });
}
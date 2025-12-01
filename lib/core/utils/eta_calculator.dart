class ETACalculator {
  static int calculateETA(int baseTime, double distance) {
    // Lógica para calcular ETA basado en distancia y tráfico
    return (baseTime + (distance * 2)).toInt();
  }

  static bool isExpressAvailable(int stock, DateTime currentTime) {
    final hour = currentTime.hour;
    return stock > 0 && hour >= 8 && hour <= 22;
  }
}
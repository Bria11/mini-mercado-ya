// lib/ui/screens/gestor/metrics_screen.dart
import 'package:flutter/material.dart';

class MetricsScreen extends StatelessWidget {
  const MetricsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Datos demo
    final avgDelivery = 22; // minutos
    final ordersPerHour = {9: 3, 10: 5, 11: 2};

    return Scaffold(
      appBar: AppBar(title: const Text('Métricas')),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              child: ListTile(
                title: const Text('Tiempo medio de entrega'),
                subtitle: Text('$avgDelivery min'),
              ),
            ),
            const SizedBox(height: 12),
            const Text('Pedidos por hora', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Expanded(
              child: ListView(
                children: ordersPerHour.entries.map((e) {
                  return ListTile(
                    title: Text('${e.key}:00'),
                    trailing: Text('${e.value} pedidos'),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


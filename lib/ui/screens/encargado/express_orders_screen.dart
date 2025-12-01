// lib/ui/screens/encargado/express_orders_screen.dart
import 'package:flutter/material.dart';

class ExpressOrdersScreen extends StatelessWidget {
  const ExpressOrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Demo: lista de pedidos express (vacía por ahora)
    final orders = <String>['Pedido 1', 'Pedido 2', 'Pedido 3'];

    return Scaffold(
      appBar: AppBar(title: const Text('Pedidos Express')),
      body: ListView.separated(
        padding: const EdgeInsets.all(12),
        itemCount: orders.length,
        separatorBuilder: (_, __) => const SizedBox(height: 8),
        itemBuilder: (context, i) {
          final o = orders[i];
          return Card(
            child: ListTile(
              title: Text(o),
              subtitle: const Text('Estado: preparando'),
              trailing: ElevatedButton(
                onPressed: () {
                  // Acción demo: marcar listo
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('$o marcado como listo')),
                  );
                },
                child: const Text('Marcar listo'),
              ),
            ),
          );
        },
      ),
    );
  }
}

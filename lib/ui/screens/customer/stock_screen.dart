import 'package:flutter/material.dart';

class StockScreen extends StatelessWidget {
  const StockScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Stock en Tiempo Real")),
      body: ListView.builder(
        itemCount: 8,
        itemBuilder: (_, i) => ListTile(
          title: Text("Producto $i"),
          subtitle: const Text("Actualizado hace 2 min"),
          trailing: Text(
            "Stock: ${15 - i}",
            style: TextStyle(
              color: (15 - i) <= 3 ? Colors.red : Colors.green,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}

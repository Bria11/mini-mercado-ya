import 'package:flutter/material.dart';

class AdminStockScreen extends StatelessWidget {
  const AdminStockScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Gestión de Stock")),
      body: const Center(child: Text("Pantalla de administración de stock")),
    );
  }
}

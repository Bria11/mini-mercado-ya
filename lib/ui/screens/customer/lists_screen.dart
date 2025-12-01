import 'package:flutter/material.dart';

class ListsScreen extends StatelessWidget {
  const ListsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Listas Recurrentes")),
      body: const Center(child: Text("Pantalla de listas recurrentes")),
    );
  }
}

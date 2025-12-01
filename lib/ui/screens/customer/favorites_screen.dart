import 'package:flutter/material.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Mis Favoritos")),
      body: ListView.builder(
        itemCount: 5,
        itemBuilder: (_, i) => Card(
          child: ListTile(
            leading: const Icon(Icons.favorite, color: Colors.red),
            title: Text("Producto favorito ${i + 1}"),
            subtitle: const Text("Precio aproximado: S/ 8.00"),
            trailing: const Icon(Icons.add_shopping_cart),
          ),
        ),
      ),
    );
  }
}

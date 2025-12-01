/*import 'package:flutter/foundation.dart';

// Modelo temporal dentro del mismo archivo
class Product {
  final String id;
  final String name;
  final double price;
  final int stock;
  final String imageUrl;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.stock,
    required this.imageUrl,
  });
}

// Provider simplificado sin Firebase por ahora
class ProductProvider with ChangeNotifier {
  List<Product> _products = [];
  bool _isLoading = false;

  List<Product> get products => _products;
  bool get isLoading => _isLoading;

  ProductProvider() {
    _loadSampleProducts();
  }

  void _loadSampleProducts() {
    _products = [
      Product(
        id: '1',
        name: 'Arroz',
        price: 2.5,
        stock: 10,
        imageUrl: '',
      ),
      Product(
        id: '2', 
        name: 'Aceite',
        price: 4.0,
        stock: 5,
        imageUrl: '',
      ),
    ];
    _isLoading = false;
    notifyListeners();
  }
}*/


/*

import 'package:flutter/foundation.dart';

class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final String imageUrl;
  final int stock;
  final int minStock;
  final bool active;
  final String category;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.stock,
    required this.minStock,
    required this.active,
    required this.category,
  });

  bool get isLowStock => stock <= minStock;
  bool get isOutOfStock => stock == 0;
  bool get isAvailable => stock > 0 && active;
}

class ProductProvider with ChangeNotifier {
  final List<Product> _products = [
    Product(
      id: '1',
      name: 'Arroz Extra',
      description: 'Arroz de grano largo 1kg',
      price: 2.50,
      imageUrl: '',
      stock: 50,
      minStock: 10,
      active: true,
      category: 'Abarrotes',
    ),
    Product(
      id: '2',
      name: 'Aceite Vegetal',
      description: 'Aceite de girasol 1L',
      price: 4.00,
      imageUrl: '',
      stock: 30,
      minStock: 5,
      active: true,
      category: 'Aceites',
    ),
    Product(
      id: '3',
      name: 'Azúcar Rubia',
      description: 'Azúcar 1kg',
      price: 1.80,
      imageUrl: '',
      stock: 40,
      minStock: 8,
      active: true,
      category: 'Endulzantes',
    ),
    Product(
      id: '4',
      name: 'Leche Entera',
      description: 'Leche 1L',
      price: 3.20,
      imageUrl: '',
      stock: 2,
      minStock: 10,
      active: true,
      category: 'Lácteos',
    ),
    Product(
      id: '5',
      name: 'Huevos',
      description: 'Docena de huevos',
      price: 5.50,
      imageUrl: '',
      stock: 15,
      minStock: 5,
      active: true,
      category: 'Huevos',
    ),
    Product(
      id: '6',
      name: 'Pan de Molde',
      description: 'Pan blanco 500g',
      price: 2.80,
      imageUrl: '',
      stock: 8,
      minStock: 5,
      active: true,
      category: 'Panadería',
    ),
  ];

  List<Product> get products => _products;
  List<Product> get availableProducts => _products.where((p) => p.isAvailable).toList();
  List<Product> get lowStockProducts => _products.where((p) => p.isLowStock).toList();

  void updateStock(String productId, int newStock) {
    final index = _products.indexWhere((p) => p.id == productId);
    if (index != -1) {
      _products[index] = Product(
        id: _products[index].id,
        name: _products[index].name,
        description: _products[index].description,
        price: _products[index].price,
        imageUrl: _products[index].imageUrl,
        stock: newStock,
        minStock: _products[index].minStock,
        active: _products[index].active,
        category: _products[index].category,
      );
      notifyListeners();
    }
  }
}
*/


/*

import 'package:flutter/foundation.dart';

// Asegúrate que esta clase Product sea IGUAL a la de models/product.dart
class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final String imageUrl;
  final int stock;
  final int minStock;
  final bool active;
  final String category;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.stock,
    required this.minStock,
    required this.active,
    required this.category,
  });

  // Añade estos métodos si faltan
  factory Product.fromMap(Map<String, dynamic> data, String id) {
    return Product(
      id: id,
      name: data['name'] ?? '',
      description: data['description'] ?? '',
      price: (data['price'] ?? 0.0).toDouble(),
      imageUrl: data['imageUrl'] ?? '',
      stock: data['stock'] ?? 0,
      minStock: data['minStock'] ?? 5,
      active: data['active'] ?? true,
      category: data['category'] ?? 'general',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'description': description,
      'price': price,
      'imageUrl': imageUrl,
      'stock': stock,
      'minStock': minStock,
      'active': active,
      'category': category,
    };
  }

  bool get isLowStock => stock <= minStock;
  bool get isOutOfStock => stock == 0;
  bool get isAvailable => stock > 0 && active;
}*/

/*
import 'package:flutter/foundation.dart';

class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final String imageUrl;
  final int stock;
  final int minStock;
  final bool active;
  final String category;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.stock,
    required this.minStock,
    required this.active,
    required this.category,
  });

  bool get isLowStock => stock <= minStock;
  bool get isOutOfStock => stock == 0;
  bool get isAvailable => stock > 0 && active;
}

class ProductProvider with ChangeNotifier {
  final List<Product> _products = [
    Product(
      id: '1',
      name: 'Arroz Extra',
      description: 'Arroz de grano largo 1kg',
      price: 2.50,
      imageUrl: '',
      stock: 50,
      minStock: 10,
      active: true,
      category: 'Abarrotes',
    ),
    Product(
      id: '2',
      name: 'Aceite Vegetal',
      description: 'Aceite de girasol 1L',
      price: 4.00,
      imageUrl: '',
      stock: 30,
      minStock: 5,
      active: true,
      category: 'Aceites',
    ),
    Product(
      id: '3',
      name: 'Azúcar Rubia',
      description: 'Azúcar 1kg',
      price: 1.80,
      imageUrl: '',
      stock: 40,
      minStock: 8,
      active: true,
      category: 'Endulzantes',
    ),
    Product(
      id: '4',
      name: 'Leche Entera',
      description: 'Leche 1L',
      price: 3.20,
      imageUrl: '',
      stock: 2,
      minStock: 10,
      active: true,
      category: 'Lácteos',
    ),
    Product(
      id: '5',
      name: 'Huevos',
      description: 'Docena de huevos',
      price: 5.50,
      imageUrl: '',
      stock: 15,
      minStock: 5,
      active: true,
      category: 'Huevos',
    ),
    Product(
      id: '6',
      name: 'Pan de Molde',
      description: 'Pan blanco 500g',
      price: 2.80,
      imageUrl: '',
      stock: 8,
      minStock: 5,
      active: true,
      category: 'Panadería',
    ),
  ];

  // GETTERS que necesita catalog_screen.dart
  List<Product> get products => _products;
  
  // AÑADE ESTE GETTER que falta
  List<Product> get availableProducts => _products.where((p) => p.isAvailable).toList();
  
  List<Product> get lowStockProducts => _products.where((p) => p.isLowStock).toList();

  void updateStock(String productId, int newStock) {
    final index = _products.indexWhere((p) => p.id == productId);
    if (index != -1) {
      _products[index] = Product(
        id: _products[index].id,
        name: _products[index].name,
        description: _products[index].description,
        price: _products[index].price,
        imageUrl: _products[index].imageUrl,
        stock: newStock,
        minStock: _products[index].minStock,
        active: _products[index].active,
        category: _products[index].category,
      );
      notifyListeners();
    }
  }
}
*/







/*

import 'package:flutter/foundation.dart';

class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final int stock;
  final int minStock;
  final bool active;
  final String category;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.stock,
    required this.minStock,
    required this.active,
    required this.category,
  });

  bool get isLowStock => stock <= minStock;
  bool get isOutOfStock => stock == 0;
  bool get isAvailable => stock > 0 && active;
}

class ProductProvider with ChangeNotifier {
  List<Product> _products = [];

  List<Product> get products => _products;
  
  ProductProvider() {
    _loadProducts();
  }

  void _loadProducts() {
    _products = [
      Product(
        id: '1',
        name: 'Arroz Extra',
        description: 'Arroz de grano largo 1kg',
        price: 2.50,
        stock: 50,
        minStock: 10,
        active: true,
        category: 'Abarrotes',
      ),
      Product(
        id: '2',
        name: 'Aceite Vegetal',
        description: 'Aceite de girasol 1L',
        price: 4.00,
        stock: 30,
        minStock: 5,
        active: true,
        category: 'Aceites',
      ),
      Product(
        id: '3',
        name: 'Azúcar Rubia',
        description: 'Azúcar 1kg',
        price: 1.80,
        stock: 40,
        minStock: 8,
        active: true,
        category: 'Endulzantes',
      ),
      Product(
        id: '4',
        name: 'Leche Entera',
        description: 'Leche 1L',
        price: 3.20,
        stock: 2,
        minStock: 10,
        active: true,
        category: 'Lácteos',
      ),
      Product(
        id: '5',
        name: 'Huevos',
        description: 'Docena de huevos',
        price: 5.50,
        stock: 15,
        minStock: 5,
        active: true,
        category: 'Huevos',
      ),
      Product(
        id: '6',
        name: 'Pan de Molde',
        description: 'Pan blanco 500g',
        price: 2.80,
        stock: 8,
        minStock: 5,
        active: true,
        category: 'Panadería',
      ),
      Product(
        id: '7',
        name: 'Atún en Lata',
        description: 'Atún en agua 180g',
        price: 3.50,
        stock: 25,
        minStock: 10,
        active: true,
        category: 'Conservas',
      ),
      Product(
        id: '8',
        name: 'Café Molido',
        description: 'Café 250g',
        price: 8.90,
        stock: 12,
        minStock: 5,
        active: true,
        category: 'Bebidas',
      ),
      Product(
        id: '9',
        name: 'Jabón Líquido',
        description: 'Jabón 750ml',
        price: 4.80,
        stock: 18,
        minStock: 8,
        active: true,
        category: 'Limpieza',
      ),
      Product(
        id: '10',
        name: 'Papel Higiénico',
        description: '4 rollos',
        price: 6.50,
        stock: 22,
        minStock: 10,
        active: true,
        category: 'Papelería',
      ),
    ];
    notifyListeners();
  }
}*/







import 'package:flutter/foundation.dart';

class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final String imageUrl; // AÑADE ESTA PROPIEDAD
  final int stock;
  final int minStock;
  final bool active;
  final String category;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl, // AÑADE AQUÍ
    required this.stock,
    required this.minStock,
    required this.active,
    required this.category,
  });

  bool get isLowStock => stock <= minStock;
  bool get isOutOfStock => stock == 0;
  bool get isAvailable => stock > 0 && active;
}

class ProductProvider with ChangeNotifier {
  List<Product> _products = [];

  List<Product> get products => _products;
  
  ProductProvider() {
    _loadProducts();
  }

  void _loadProducts() {
    _products = [
      Product(
        id: '1',
        name: 'Arroz Extra',
        description: 'Arroz de grano largo 1kg',
        price: 2.50,
        imageUrl: 'https://wongfood.vtexassets.com/arquivos/ids/179051-1200-auto?v=636445158328630000&width=1200&height=auto&aspect=true',
        stock: 50,
        minStock: 10,
        active: true,
        category: 'Abarrotes',
      ),
      Product(
        id: '2',
        name: 'Aceite Vegetal',
        description: 'Aceite de girasol 1L',
        price: 4.00,
        imageUrl: 'https://plazavea.vteximg.com.br/arquivos/ids/30213021-1000-1000/20355359.jpg',
        stock: 30,
        minStock: 5,
        active: true,
        category: 'Aceites',
      ),
      Product(
        id: '3',
        name: 'Azúcar Rubia',
        description: 'Azúcar 1kg',
        price: 1.80,
        imageUrl: 'https://plazavea.vteximg.com.br/arquivos/ids/30578637-1000-1000/20283176.jpg',
        stock: 40,
        minStock: 8,
        active: true,
        category: 'Endulzantes',
      ),
      Product(
        id: '4',
        name: 'Leche Entera',
        description: 'Leche 1L',
        price: 3.20,
        imageUrl: 'https://plazavea.vteximg.com.br/arquivos/ids/31879700-1000-1000/358217.jpg',
        stock: 2,
        minStock: 10,
        active: true,
        category: 'Lácteos',
      ),
      Product(
        id: '5',
        name: 'Huevos',
        description: 'Docena de huevos',
        price: 5.50,
        imageUrl: 'https://almacencooperativo.com.ar/wp-content/uploads/2020/11/Docena-de-huevos-de-campo.jpg',
        stock: 15,
        minStock: 5,
        active: true,
        category: 'Huevos',
      ),
      Product(
        id: '6',
        name: 'Pan de Molde',
        description: 'Pan blanco 500g',
        price: 2.80,
        imageUrl: 'https://plazavea.vteximg.com.br/arquivos/ids/30571302-1000-1000/20468213.jpg',
        stock: 8,
        minStock: 5,
        active: true,
        category: 'Panadería',
      ),
    ];
    notifyListeners();
  }
}

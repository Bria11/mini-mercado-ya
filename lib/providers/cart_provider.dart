/*import 'package:flutter/foundation.dart';
import 'product_provider.dart';

class CartItem {
  final Product product;
  int quantity;

  CartItem({
    required this.product,
    required this.quantity,
  });

  double get subtotal => product.price * quantity;
}

class CartProvider with ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => _items;
  
  int get itemCount => _items.fold(0, (sum, item) => sum + item.quantity);
  
  double get totalAmount {
    return _items.fold(0.0, (sum, item) => sum + item.subtotal);
  }

  bool get isEmpty => _items.isEmpty;

  // Agregar producto al carrito
  void addItem(Product product, [int quantity = 1]) {
    final existingIndex = _items.indexWhere((item) => item.product.id == product.id);
    
    if (existingIndex >= 0) {
      // Si ya existe, aumenta la cantidad
      _items[existingIndex].quantity += quantity;
    } else {
      // Si no existe, añade nuevo item
      _items.add(CartItem(product: product, quantity: quantity));
    }
    
    notifyListeners();
  }

  // Remover producto del carrito
  void removeItem(String productId, [bool removeAll = false]) {
    final existingIndex = _items.indexWhere((item) => item.product.id == productId);
    
    if (existingIndex >= 0) {
      if (removeAll || _items[existingIndex].quantity == 1) {
        // Remover completamente
        _items.removeAt(existingIndex);
      } else {
        // Disminuir cantidad
        _items[existingIndex].quantity--;
      }
      
      notifyListeners();
    }
  }

  // Limpiar carrito
  void clear() {
    _items.clear();
    notifyListeners();
  }

  // Verificar si un producto está en el carrito
  bool isInCart(Product product) {
    return _items.any((item) => item.product.id == product.id);
  }

  // Obtener cantidad de un producto en el carrito
  int getProductQuantity(Product product) {
    final item = _items.firstWhere(
      (item) => item.product.id == product.id,
      orElse: () => CartItem(product: product, quantity: 0),
    );
    return item.quantity;
  }
}*/




import 'package:flutter/foundation.dart';
import 'product_provider.dart';

class CartItem {
  final Product product;
  int quantity;

  CartItem({
    required this.product,
    required this.quantity,
  });

  double get subtotal => product.price * quantity;
}

class CartProvider with ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => _items;
  
  int get itemCount => _items.fold(0, (sum, item) => sum + item.quantity);
  
  double get totalAmount {
    return _items.fold(0.0, (sum, item) => sum + item.subtotal);
  }

  bool get isEmpty => _items.isEmpty;

  void addItem(Product product, [int quantity = 1]) {
    final existingIndex = _items.indexWhere((item) => item.product.id == product.id);
    
    if (existingIndex >= 0) {
      _items[existingIndex].quantity += quantity;
    } else {
      _items.add(CartItem(product: product, quantity: quantity));
    }
    
    notifyListeners();
  }

  void removeItem(String productId, [bool removeAll = false]) {
    final existingIndex = _items.indexWhere((item) => item.product.id == productId);
    
    if (existingIndex >= 0) {
      if (removeAll || _items[existingIndex].quantity == 1) {
        _items.removeAt(existingIndex);
      } else {
        _items[existingIndex].quantity--;
      }
      
      notifyListeners();
    }
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }

  bool isInCart(Product product) {
    return _items.any((item) => item.product.id == product.id);
  }

  int getProductQuantity(Product product) {
    final item = _items.firstWhere(
      (item) => item.product.id == product.id,
      orElse: () => CartItem(product: product, quantity: 0),
    );
    return item.quantity;
  }
}
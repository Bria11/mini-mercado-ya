import 'package:flutter/foundation.dart';
import '../data/models/product.dart';
import '../data/services/product_service.dart';

class ProductProvider with ChangeNotifier {
  final ProductService _productService = ProductService();
  
  List<Product> _products = [];
  List<Product> _favorites = [];
  bool _isLoading = true;
  String? _error;

  List<Product> get products => _products;
  List<Product> get favorites => _favorites;
  bool get isLoading => _isLoading;
  String? get error => _error;

  ProductProvider() {
    _loadProducts();
  }

  void _loadProducts() {
    _productService.getProducts().listen(
      (List<Product> products) {
        _products = products;
        _isLoading = false;
        _error = null;
        notifyListeners();
      },
      onError: (error) {
        _isLoading = false;
        _error = 'Error cargando productos: $error';
        notifyListeners();
        if (kDebugMode) {
          print('Error en ProductProvider: $error');
        }
      },
    );
  }

  void toggleFavorite(Product product) {
    if (_favorites.any((p) => p.id == product.id)) {
      _favorites.removeWhere((p) => p.id == product.id);
    } else {
      _favorites.add(product);
    }
    notifyListeners();
  }

  bool isFavorite(Product product) {
    return _favorites.any((p) => p.id == product.id);
  }
}
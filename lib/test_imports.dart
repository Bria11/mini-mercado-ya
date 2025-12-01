// Archivo temporal para testear importaciones
import 'data/models/product.dart';
import 'data/services/product_service.dart';

void testImports() {
  // Test Product
  final product = Product(
    id: '1',
    name: 'Test Product',
    description: 'Test Description',
    price: 10.0,
    imageUrl: '',
    stock: 10,
    minStock: 5,
    active: true,
    category: 'test',
  );
  print('✅ Product import works');

  // Test ProductService
  final service = ProductService();
  print('✅ ProductService import works');
}
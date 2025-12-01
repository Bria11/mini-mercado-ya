import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/product.dart';

class ProductService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Stream<List<Product>> getProducts() {
    return _firestore
        .collection('products')
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => Product(
                  id: doc.id,
                  name: doc['name'] ?? '',
                  description: doc['description'] ?? '',
                  price: (doc['price'] ?? 0.0).toDouble(),
                  imageUrl: doc['imageUrl'] ?? '',
                  stock: doc['stock'] ?? 0,
                  minStock: doc['minStock'] ?? 5,
                  active: doc['active'] ?? true,
                  category: doc['category'] ?? 'general',
                ))
            .toList());
  }
}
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
}
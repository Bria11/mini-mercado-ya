/*import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';   // ← IMPORTANTE
import '../../../routes/app_routes.dart';
import '../../widgets/product_card.dart';

class CatalogScreen extends StatelessWidget {
  const CatalogScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Catálogo"),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: () => Navigator.pushNamed(context, AppRoutes.favorites),
          ),
          IconButton(
            icon: const Icon(Icons.list),
            onPressed: () => Navigator.pushNamed(context, AppRoutes.lists),
          ),
          IconButton(
            icon: const Icon(Icons.bolt),
            onPressed: () =>
                Navigator.pushNamed(context, AppRoutes.expressCheckout),
          ),
        ],
      ),

      drawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(
              child: Text(
                "MiniMercadoYa",
                style: TextStyle(fontSize: 22),
              ),
            ),

            ListTile(
              title: const Text("Catálogo"),
              leading: const Icon(Icons.storefront),
              onTap: () => Navigator.pushNamed(context, AppRoutes.catalog),
            ),
            ListTile(
              title: const Text("Favoritos"),
              leading: const Icon(Icons.favorite),
              onTap: () => Navigator.pushNamed(context, AppRoutes.favorites),
            ),
            ListTile(
              title: const Text("Listas recurrentes"),
              leading: const Icon(Icons.playlist_add),
              onTap: () => Navigator.pushNamed(context, AppRoutes.lists),
            ),
            ListTile(
              title: const Text("Express checkout"),
              leading: const Icon(Icons.bolt),
              onTap: () =>
                  Navigator.pushNamed(context, AppRoutes.expressCheckout),
            ),

            const Divider(),

            ListTile(
              title: const Text("Pedidos Express (Encargado)"),
              leading: const Icon(Icons.event_available),
              onTap: () =>
                  Navigator.pushNamed(context, AppRoutes.expressOrders),
            ),

            ListTile(
              title: const Text("Stock (Admin)"),
              leading: const Icon(Icons.inventory),
              onTap: () =>
                  Navigator.pushNamed(context, AppRoutes.adminStock),
            ),

            ListTile(
              title: const Text("Repartidor"),
              leading: const Icon(Icons.delivery_dining),
              onTap: () => Navigator.pushNamed(context, AppRoutes.delivery),
            ),

            ListTile(
              title: const Text("Métricas"),
              leading: const Icon(Icons.analytics),
              onTap: () => Navigator.pushNamed(context, AppRoutes.metrics),
            ),
          ],
        ),
      ),

      // ---------------------------------------------------
      // 🔥 Aquí empieza el CÓDIGO CORRECTO que lee Firebase
      // ---------------------------------------------------
      body: StreamBuilder(
        stream: FirebaseFirestore.instance.collection('products').snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(
              child: Text("No hay productos disponibles"),
            );
          }

          final docs = snapshot.data!.docs;

          return ListView.builder(
            itemCount: docs.length,
            itemBuilder: (_, i) {
              final data = docs[i].data() as Map<String, dynamic>;

              return ProductCard(
                name: data["nombre"] ?? "Sin nombre",
                price: (data["precio"] ?? 0).toDouble(),
                stock: data["stock"] ?? 0,
                imageUrl: data["imageUrl"] ?? "",
              );
            },
          );
        },
      ),
    );
  }
}*/

/*import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:mini_mercado_ya/data/models/product.dart';
import '../../../routes/app_routes.dart';
import '../../widgets/product_card.dart';

class CatalogScreen extends StatelessWidget {
  const CatalogScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Catálogo"),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: () => Navigator.pushNamed(context, AppRoutes.favorites),
          ),
          IconButton(
            icon: const Icon(Icons.list),
            onPressed: () => Navigator.pushNamed(context, AppRoutes.lists),
          ),
          IconButton(
            icon: const Icon(Icons.bolt),
            onPressed: () =>
                Navigator.pushNamed(context, AppRoutes.expressCheckout),
          ),
        ],
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance.collection('products').snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(
              child: Text("No hay productos disponibles"),
            );
          }

          final docs = snapshot.data!.docs;

          return GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 0.7,
            ),
            itemCount: docs.length,
            itemBuilder: (context, index) {
              final data = docs[index].data() as Map<String, dynamic>;
              
              // Verifica que los datos existen
              final productData = {
                'id': docs[index].id,
                'name': data["name"] ?? data["nombre"] ?? "Sin nombre",
                'description': data["description"] ?? data["descripcion"] ?? "",
                'price': (data["price"] ?? data["precio"] ?? 0.0).toDouble(),
                'imageUrl': data["imageUrl"] ?? "",
                'stock': data["stock"] ?? 0,
                'minStock': data["minStock"] ?? 5,
                'active': data["active"] ?? true,
                'category': data["category"] ?? "general",
              };

              // Crea un producto temporal
              final product = Product(
                id: productData['id']!,
                name: productData['name']!,
                description: productData['description']!,
                price: productData['price']!,
                imageUrl: productData['imageUrl']!,
                stock: productData['stock']!,
                minStock: productData['minStock']!,
                active: productData['active']!,
                category: productData['category']!,
              );

              return ProductCard(product: product);
            },
          );
        },
      ),
    );
  }
}
*/




/*
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../providers/product_provider.dart';

class CatalogScreen extends StatelessWidget {
  const CatalogScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final productProvider = Provider.of<ProductProvider>(context);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Catálogo de Productos'),
      ),
      body: productProvider.products.isEmpty
          ? const Center(
              child: Text('No hay productos disponibles'),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: productProvider.products.length,
              itemBuilder: (context, index) {
                final product = productProvider.products[index];
                
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: const Icon(Icons.shopping_basket, color: Colors.green),
                    title: Text(product.name),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(product.description),
                        const SizedBox(height: 4),
                        Text(
                          '\$${product.price.toStringAsFixed(2)} - Stock: ${product.stock}',
                          style: TextStyle(
                            color: product.isLowStock ? Colors.orange : Colors.green,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.add_shopping_cart),
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('${product.name} agregado al carrito'),
                            backgroundColor: Colors.green,
                          ),
                        );
                      },
                    ),
                  ),
                );
              },
            ),
    );
  }
}*/









/*
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../providers/product_provider.dart'; // Asegúrate que esto importa la clase Product
import '../../../providers/favorites_provider.dart';

// Si Product no se importa, añade este alias:
// import '../../../providers/product_provider.dart' as pp;

class CatalogScreen extends StatelessWidget {
  const CatalogScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final productProvider = Provider.of<ProductProvider>(context);
    
    // Si sigue el error, prueba esto:
    // final products = productProvider.products as List<dynamic>;
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Catálogo de Productos'),
        backgroundColor: Colors.green,
      ),
      body: _buildCatalogBody(context, productProvider),
    );
  }

  Widget _buildCatalogBody(BuildContext context, ProductProvider productProvider) {
    if (productProvider.products.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }
    
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 0.75,
      ),
      itemCount: productProvider.products.length,
      itemBuilder: (context, index) {
        // Usa 'dynamic' temporalmente si hay error
        final product = productProvider.products[index];
        return _buildProductCard(context, product);
      },
    );
  }

  Widget _buildProductCard(BuildContext context, dynamic product) {
    // Convierte a Map para acceder a las propiedades
    final productMap = _productToMap(product);
    
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Icono
            Center(
              child: Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: Colors.green.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.shopping_basket,
                  size: 35,
                  color: Colors.green,
                ),
              ),
            ),
            
            const SizedBox(height: 12),
            
            // Nombre
            Text(
              productMap['name'] ?? 'Producto',
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            
            const SizedBox(height: 4),
            
            // Descripción
            Text(
              productMap['description'] ?? 'Descripción',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[600],
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            
            const Spacer(),
            
            // Precio y stock
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Precio
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.green[50],
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    '\$${productMap['price']?.toStringAsFixed(2) ?? '0.00'}',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),
                ),
                
                // Stock
                Row(
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: _getStockColor(productMap['stock'] ?? 0),
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '${productMap['stock'] ?? 0}',
                      style: const TextStyle(fontSize: 12),
                    ),
                  ],
                ),
              ],
            ),
            
            const SizedBox(height: 8),
            
            // Botón
            ElevatedButton(
              onPressed: () {
                _showSnackBar(context, productMap['name'] ?? 'Producto');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                minimumSize: const Size(double.infinity, 36),
              ),
              child: const Text('Agregar'),
            ),
          ],
        ),
      ),
    );
  }

  Map<String, dynamic> _productToMap(dynamic product) {
    // Si es una instancia de Product
    if (product is Product) {
      return {
        'id': product.id,
        'name': product.name,
        'description': product.description,
        'price': product.price,
        'stock': product.stock,
        'category': product.category,
      };
    }
    
    // Si es un Map
    if (product is Map<String, dynamic>) {
      return product;
    }
    
    // Si es otra cosa
    return {
      'id': '1',
      'name': 'Producto',
      'description': 'Descripción',
      'price': 0.0,
      'stock': 0,
      'category': 'General',
    };
  }

  Color _getStockColor(int stock) {
    if (stock == 0) return Colors.red;
    if (stock <= 5) return Colors.orange;
    return Colors.green;
  }

  void _showSnackBar(BuildContext context, String productName) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$productName agregado'),
        backgroundColor: Colors.green,
      ),
    );
  }
}*/







/*
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../providers/product_provider.dart';
import '../../../providers/favorites_provider.dart';

class CatalogScreen extends StatelessWidget {
  const CatalogScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final productProvider = Provider.of<ProductProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Catálogo de Productos'),
        backgroundColor: Colors.green,
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite, color: Colors.white),
            onPressed: () {
              Navigator.pushNamed(context, '/favorites');
            },
          ),
          IconButton(
            icon: const Icon(Icons.shopping_cart, color: Colors.white),
            onPressed: () {
              Navigator.pushNamed(context, '/express-checkout');
            },
          ),
        ],
      ),
      body: productProvider.products.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : _buildProductGrid(context, productProvider),
    );
  }

  Widget _buildProductGrid(BuildContext context, ProductProvider productProvider) {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 0.85,
      ),
      itemCount: productProvider.products.length,
      itemBuilder: (context, index) {
        final product = productProvider.products[index];
        return _buildProductCard(context, product);
      },
    );
  }

  Widget _buildProductCard(BuildContext context, Product product) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // IMAGEN DEL PRODUCTO
          Container(
            height: 120,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
              color: Colors.grey[200],
            ),
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
              child: CachedNetworkImage(
                imageUrl: product.imageUrl,
                fit: BoxFit.cover,
                placeholder: (context, url) => Container(
                  color: Colors.grey[200],
                  child: const Center(
                    child: CircularProgressIndicator(),
                  ),
                ),
                errorWidget: (context, url, error) => Container(
                  color: Colors.grey[200],
                  child: const Center(
                    child: Icon(Icons.error, color: Colors.grey),
                  ),
                ),
              ),
            ),
          ),
          
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Nombre del producto
                Text(
                  product.name,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    height: 1.2,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                
                const SizedBox(height: 4),
                
                // Descripción
                Text(
                  product.description,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                
                const SizedBox(height: 8),
                
                // Precio y categoría
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.green[50],
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '\$${product.price.toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: _getCategoryColor(product.category),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          product.category,
                          style: const TextStyle(
                            fontSize: 10,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: 8),
                
                // Stock y botón
                Row(
                  children: [
                    // Indicador de stock
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: _getStockColor(product.stock, product.minStock),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        'Stock: ${product.stock}',
                        style: const TextStyle(
                          fontSize: 11,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    
                    const Spacer(),
                    
                    // Botón agregar
                    ElevatedButton(
                      onPressed: product.isAvailable
                          ? () {
                              _addToCart(context, product);
                            }
                          : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: const Text(
                        'Agregar',
                        style: TextStyle(fontSize: 14),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Color _getCategoryColor(String category) {
    switch (category.toLowerCase()) {
      case 'abarrotes':
        return Colors.orange;
      case 'aceites':
        return Colors.yellow[700]!;
      case 'endulzantes':
        return Colors.pink;
      case 'lácteos':
        return Colors.blue;
      case 'huevos':
        return Colors.yellow[600]!;
      case 'panadería':
        return Colors.brown;
      case 'conservas':
        return Colors.red;
      case 'bebidas':
        return Colors.purple;
      case 'limpieza':
        return Colors.cyan;
      case 'papelería':
        return Colors.teal;
      default:
        return Colors.green;
    }
  }

  Color _getStockColor(int stock, int minStock) {
    if (stock == 0) return Colors.red;
    if (stock <= minStock) return Colors.orange;
    return Colors.green;
  }

  void _addToCart(BuildContext context, Product product) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${product.name} agregado al carrito'),
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }
}*/









import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../providers/product_provider.dart';
import '../../../providers/cart_provider.dart';

class CatalogScreen extends StatelessWidget {
  const CatalogScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final productProvider = Provider.of<ProductProvider>(context);
    final cartProvider = Provider.of<CartProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Catálogo'),
        actions: [
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart),
                onPressed: () {
                  Navigator.pushNamed(context, '/express-checkout');
                },
              ),
              if (cartProvider.itemCount > 0)
                Positioned(
                  right: 8,
                  top: 8,
                  child: Container(
                    padding: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      cartProvider.itemCount.toString(),
                      style: const TextStyle(color: Colors.white, fontSize: 10),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 0.8,
        ),
        itemCount: productProvider.products.length,
        itemBuilder: (context, index) {
          final product = productProvider.products[index];
          final cartQuantity = cartProvider.getProductQuantity(product);
          
          return Card(
            child: Column(
              children: [
                // Imagen
                Container(
                  height: 100,
                  width: double.infinity,
                  child: CachedNetworkImage(
                    imageUrl: product.imageUrl,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => const Center(child: CircularProgressIndicator()),
                    errorWidget: (context, url, error) => const Icon(Icons.error),
                  ),
                ),
                
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: Column(
                    children: [
                      Text(
                        product.name,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                        maxLines: 2,
                      ),
                      Text('\$${product.price}'),
                      
                      // Contador o botón
                      if (cartQuantity > 0)
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.remove),
                              onPressed: () => cartProvider.removeItem(product.id),
                              iconSize: 18,
                            ),
                            Text('$cartQuantity'),
                            IconButton(
                              icon: const Icon(Icons.add),
                              onPressed: () => cartProvider.addItem(product),
                              iconSize: 18,
                            ),
                          ],
                        )
                      else
                        IconButton(
                          icon: const Icon(Icons.add_shopping_cart),
                          onPressed: () {
                            cartProvider.addItem(product);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('${product.name} agregado'),
                                backgroundColor: Colors.green,
                              ),
                            );
                          },
                        ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
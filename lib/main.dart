/*import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

import 'routes/app_routes.dart';
import 'ui/screens/customer/catalog_screen.dart';*/


/*import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'providers/product_provider.dart';*/
/*
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mini Mercado Ya',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.green,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mini Mercado Ya'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Título
            const Text(
              '¡Bienvenido!',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 10),
            const Text(
              'Sistema de Gestión para Minimarket',
              style: TextStyle(fontSize: 16, color: Colors.grey),
              textAlign: TextAlign.center,
            ),
            
            const SizedBox(height: 40),
            
            // Tarjetas de funciones
            _buildFunctionCard(
              context,
              icon: Icons.storefront,
              title: 'Catálogo de Productos',
              subtitle: 'Ver y comprar productos',
              color: Colors.green,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const CatalogScreen()),
                );
              },
            ),
            
            const SizedBox(height: 20),
            
            _buildFunctionCard(
              context,
              icon: Icons.favorite,
              title: 'Favoritos',
              subtitle: 'Tus productos favoritos',
              color: Colors.red,
              onTap: () {},
            ),
            
            const SizedBox(height: 20),
            
            _buildFunctionCard(
              context,
              icon: Icons.bolt,
              title: 'Pedido Express',
              subtitle: 'Entrega en 30-60 min',
              color: Colors.orange,
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFunctionCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 4,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: color, size: 30),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }
}

// Pantalla del catálogo
class CatalogScreen extends StatelessWidget {
  const CatalogScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Catálogo'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView(
        children: const [
          ListTile(
            leading: Icon(Icons.rice_bowl, color: Colors.green),
            title: Text('Arroz Extra'),
            subtitle: Text('\$2.50 - Stock: 50 unidades'),
            trailing: Icon(Icons.add_shopping_cart),
          ),
          ListTile(
            leading: Icon(Icons.local_drink, color: Colors.green),
            title: Text('Aceite Vegetal'),
            subtitle: Text('\$4.00 - Stock: 30 unidades'),
            trailing: Icon(Icons.add_shopping_cart),
          ),
          ListTile(
            leading: Icon(Icons.cake, color: Colors.green),
            title: Text('Azúcar'),
            subtitle: Text('\$1.80 - Stock: 40 unidades'),
            trailing: Icon(Icons.add_shopping_cart),
          ),
        ],
      ),
    );
  }
}
*/














/*
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key}); // Añadido key parameter

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ProductProvider()),
      ],
      child: MaterialApp(
        title: 'Mini Mercado Ya',
        theme: ThemeData(
          primarySwatch: Colors.blue,
        ),
        home: const Scaffold(
          body: Center(child: Text('App funcionando')),
        ),
      ),
    );
  }
}*/

/*

import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'firebase_options.dart';

// Importaciones de pantallas
import 'ui/screens/customer/catalog_screen.dart';
import 'ui/screens/customer/favorites_screen.dart';
import 'ui/screens/customer/express_checkout_screen.dart';
import 'ui/screens/customer/lists_screen.dart';
import 'ui/screens/customer/stock_screen.dart';
import 'ui/screens/encargado/express_orders_screen.dart';
import 'ui/screens/admin/admin_stock_screen.dart';
import 'ui/screens/repartidor/delivery_screen.dart';
import 'ui/screens/gestor/metrics_screen.dart';

// Importaciones de providers
import 'providers/product_provider.dart';
import 'providers/favorites_provider.dart';
import 'providers/lists_provider.dart';
import 'providers/order_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ProductProvider()),
        ChangeNotifierProvider(create: (_) => FavoritesProvider()),
        ChangeNotifierProvider(create: (_) => ListsProvider()),
        ChangeNotifierProvider(create: (_) => OrderProvider()),
      ],
      child: MaterialApp(
        title: 'Mini Mercado Ya',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: Colors.green,
          useMaterial3: true,
        ),
        initialRoute: '/',
        routes: {
          '/': (context) => const HomeScreen(),
          '/catalog': (context) => const CatalogScreen(),
          '/favorites': (context) => const FavoritesScreen(),
          '/express-checkout': (context) => const ExpressCheckoutScreen(),
          '/lists': (context) => const ListsScreen(),
          '/stock': (context) => const StockScreen(),
          '/express-orders': (context) => const ExpressOrdersScreen(),
          '/admin-stock': (context) => const AdminStockScreen(),
          '/delivery': (context) => const DeliveryScreen(),
          '/metrics': (context) => const MetricsScreen(),
        },
      ),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mini Mercado Ya'),
        centerTitle: true,
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.green,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Mini Mercado Ya',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    'Sistema de Gestión',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            
            // CLIENTE
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'CLIENTE',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.grey,
                ),
              ),
            ),
            _buildDrawerItem(
              context,
              icon: Icons.storefront,
              title: 'Catálogo',
              route: '/catalog',
            ),
            _buildDrawerItem(
              context,
              icon: Icons.favorite,
              title: 'Favoritos',
              route: '/favorites',
            ),
            _buildDrawerItem(
              context,
              icon: Icons.list,
              title: 'Mis Listas',
              route: '/lists',
            ),
            _buildDrawerItem(
              context,
              icon: Icons.bolt,
              title: 'Pedido Express',
              route: '/express-checkout',
            ),
            _buildDrawerItem(
              context,
              icon: Icons.inventory,
              title: 'Ver Stock',
              route: '/stock',
            ),
            
            const Divider(),
            
            // ENCARGADO
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'ENCARGADO',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.grey,
                ),
              ),
            ),
            _buildDrawerItem(
              context,
              icon: Icons.event_available,
              title: 'Pedidos Express',
              route: '/express-orders',
            ),
            
            // ADMIN
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'ADMINISTRADOR',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.grey,
                ),
              ),
            ),
            _buildDrawerItem(
              context,
              icon: Icons.manage_accounts,
              title: 'Gestión de Stock',
              route: '/admin-stock',
            ),
            
            // REPARTIDOR
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'REPARTIDOR',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.grey,
                ),
              ),
            ),
            _buildDrawerItem(
              context,
              icon: Icons.delivery_dining,
              title: 'Entregas',
              route: '/delivery',
            ),
            
            // GESTOR
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'GESTOR',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.grey,
                ),
              ),
            ),
            _buildDrawerItem(
              context,
              icon: Icons.analytics,
              title: 'Métricas',
              route: '/metrics',
            ),
          ],
        ),
      ),
      body: _buildHomeBody(context),
    );
  }

  Widget _buildDrawerItem(BuildContext context, {
    required IconData icon,
    required String title,
    required String route,
  }) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      onTap: () {
        Navigator.pop(context);
        Navigator.pushNamed(context, route);
      },
    );
  }

  Widget _buildHomeBody(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Banner de bienvenida
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.green[50],
              borderRadius: BorderRadius.circular(15),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '¡Bienvenido a Mini Mercado Ya!',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  'Pedidos express en 30-60 min • Stock en tiempo real • Listas guardadas',
                  style: TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 30),
          
          // Funcionalidades principales
          const Text(
            'Funcionalidades Principales',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          
          const SizedBox(height: 15),
          
          Expanded(
            child: GridView(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                childAspectRatio: 1.2,
              ),
              children: [
                _buildFeatureCard(
                  icon: Icons.storefront,
                  title: 'Catálogo',
                  subtitle: 'Ver productos',
                  color: Colors.green,
                  onTap: () => Navigator.pushNamed(context, '/catalog'),
                ),
                _buildFeatureCard(
                  icon: Icons.favorite,
                  title: 'Favoritos',
                  subtitle: 'Productos frecuentes',
                  color: const Color.fromARGB(255, 106, 48, 153),
                  onTap: () => Navigator.pushNamed(context, '/favorites'),
                ),
                _buildFeatureCard(
                  icon: Icons.bolt,
                  title: 'Express',
                  subtitle: '30-60 min',
                  color: Colors.orange,
                  onTap: () => Navigator.pushNamed(context, '/express-checkout'),
                ),
                _buildFeatureCard(
                  icon: Icons.list,
                  title: 'Listas',
                  subtitle: 'Compras recurrentes',
                  color: Colors.blue,
                  onTap: () => Navigator.pushNamed(context, '/lists'),
                ),
                _buildFeatureCard(
                  icon: Icons.inventory,
                  title: 'Stock',
                  subtitle: 'Disponibilidad',
                  color: Colors.purple,
                  onTap: () => Navigator.pushNamed(context, '/stock'),
                ),
                _buildFeatureCard(
                  icon: Icons.analytics,
                  title: 'Métricas',
                  subtitle: 'Estadísticas',
                  color: Colors.teal,
                  onTap: () => Navigator.pushNamed(context, '/metrics'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 3,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: color, size: 30),
              ),
              const SizedBox(height: 10),
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 5),
              Text(
                subtitle,
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: 12,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

*/







/*


import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'firebase_options.dart';

import 'providers/product_provider.dart';
import 'providers/favorites_provider.dart';
import 'providers/lists_provider.dart';
import 'providers/order_provider.dart';

// Importa todas las pantallas
import 'ui/screens/customer/catalog_screen.dart';
import 'ui/screens/customer/favorites_screen.dart';
import 'ui/screens/customer/lists_screen.dart';
import 'ui/screens/customer/express_checkout_screen.dart';
import 'ui/screens/customer/stock_screen.dart';
import 'ui/screens/encargado/express_orders_screen.dart';
import 'ui/screens/admin/admin_stock_screen.dart';
import 'ui/screens/repartidor/delivery_screen.dart';
import 'ui/screens/gestor/metrics_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ProductProvider()),
        ChangeNotifierProvider(create: (_) => FavoritesProvider()),
        ChangeNotifierProvider(create: (_) => ListsProvider()),
        ChangeNotifierProvider(create: (_) => OrderProvider()),
      ],
      child: MaterialApp(
        title: 'Mini Mercado Ya',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: Colors.green,
          useMaterial3: true,
        ),
        home: const HomeScreen(),
        routes: {
          '/catalog': (context) => const CatalogScreen(),
          '/favorites': (context) => const FavoritesScreen(),
          '/lists': (context) => const ListsScreen(),
          '/express-checkout': (context) => const ExpressCheckoutScreen(),
          '/stock': (context) => const StockScreen(),
          '/express-orders': (context) => const ExpressOrdersScreen(),
          '/admin-stock': (context) => const AdminStockScreen(),
          '/delivery': (context) => const DeliveryScreen(),
          '/metrics': (context) => const MetricsScreen(),
        },
      ),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mini Mercado Ya'),
        backgroundColor: Colors.green,
      ),
      drawer: _buildDrawer(context),
      body: _buildHomeBody(context),
    );
  }

  Widget _buildDrawer(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(color: Colors.green),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Mini Mercado Ya',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  'Pedidos express 30-60 min',
                  style: TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),
          
          // Cliente
          const ListTile(title: Text('CLIENTE', style: TextStyle(fontWeight: FontWeight.bold))),
          ListTile(
            leading: const Icon(Icons.storefront),
            title: const Text('Catálogo'),
            onTap: () => Navigator.pushNamed(context, '/catalog'),
          ),
          ListTile(
            leading: const Icon(Icons.favorite),
            title: const Text('Favoritos'),
            onTap: () => Navigator.pushNamed(context, '/favorites'),
          ),
          ListTile(
            leading: const Icon(Icons.list),
            title: const Text('Mis Listas'),
            onTap: () => Navigator.pushNamed(context, '/lists'),
          ),
          ListTile(
            leading: const Icon(Icons.bolt),
            title: const Text('Pedido Express'),
            onTap: () => Navigator.pushNamed(context, '/express-checkout'),
          ),
          ListTile(
            leading: const Icon(Icons.inventory),
            title: const Text('Ver Stock'),
            onTap: () => Navigator.pushNamed(context, '/stock'),
          ),
          
          const Divider(),
          
          // Encargado
          const ListTile(title: Text('ENCARGADO', style: TextStyle(fontWeight: FontWeight.bold))),
          ListTile(
            leading: const Icon(Icons.event_available),
            title: const Text('Pedidos Express'),
            onTap: () => Navigator.pushNamed(context, '/express-orders'),
          ),
          
          // Admin
          const ListTile(title: Text('ADMINISTRADOR', style: TextStyle(fontWeight: FontWeight.bold))),
          ListTile(
            leading: const Icon(Icons.manage_accounts),
            title: const Text('Gestión de Stock'),
            onTap: () => Navigator.pushNamed(context, '/admin-stock'),
          ),
          
          // Repartidor
          const ListTile(title: Text('REPARTIDOR', style: TextStyle(fontWeight: FontWeight.bold))),
          ListTile(
            leading: const Icon(Icons.delivery_dining),
            title: const Text('Entregas'),
            onTap: () => Navigator.pushNamed(context, '/delivery'),
          ),
          
          // Gestor
          const ListTile(title: Text('GESTOR', style: TextStyle(fontWeight: FontWeight.bold))),
          ListTile(
            leading: const Icon(Icons.analytics),
            title: const Text('Métricas'),
            onTap: () => Navigator.pushNamed(context, '/metrics'),
          ),
        ],
      ),
    );
  }

  Widget _buildHomeBody(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Banner
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.green[50],
              borderRadius: BorderRadius.circular(15),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '¡Bienvenido!',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  'Pedidos express en 30-60 minutos • Stock en tiempo real',
                  style: TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 30),
          
          // Botones principales
          Expanded(
            child: GridView(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                childAspectRatio: 1.2,
              ),
              children: [
                _buildFeatureCard(
                  icon: Icons.storefront,
                  title: 'Catálogo',
                  subtitle: 'Ver productos',
                  color: Colors.green,
                  onTap: () => Navigator.pushNamed(context, '/catalog'),
                ),
                _buildFeatureCard(
                  icon: Icons.favorite,
                  title: 'Favoritos',
                  subtitle: 'Productos frecuentes',
                  color: Colors.red,
                  onTap: () => Navigator.pushNamed(context, '/favorites'),
                ),
                _buildFeatureCard(
                  icon: Icons.bolt,
                  title: 'Express',
                  subtitle: '30-60 min',
                  color: Colors.orange,
                  onTap: () => Navigator.pushNamed(context, '/express-checkout'),
                ),
                _buildFeatureCard(
                  icon: Icons.list,
                  title: 'Listas',
                  subtitle: 'Compras recurrentes',
                  color: Colors.blue,
                  onTap: () => Navigator.pushNamed(context, '/lists'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 3,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: color, size: 30),
              ),
              const SizedBox(height: 10),
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 5),
              Text(
                subtitle,
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: 12,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}*/






/*
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'firebase_options.dart';

import 'providers/product_provider.dart';
import 'providers/favorites_provider.dart';
import 'providers/lists_provider.dart';
import 'providers/order_provider.dart';
import 'providers/cart_provider.dart'; // AÑADE ESTO

import 'ui/screens/customer/catalog_screen.dart';
import 'ui/screens/customer/favorites_screen.dart';
import 'ui/screens/customer/express_checkout_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ProductProvider()),
        ChangeNotifierProvider(create: (_) => FavoritesProvider()),
        ChangeNotifierProvider(create: (_) => ListsProvider()),
        ChangeNotifierProvider(create: (_) => OrderProvider()),
        ChangeNotifierProvider(create: (_) => CartProvider()), // AÑADE ESTO
      ],
      child: MaterialApp(
        title: 'Mini Mercado Ya',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: Colors.green,
          useMaterial3: true,
        ),
        home: const HomeScreen(),
        routes: {
          '/catalog': (context) => const CatalogScreen(),
          '/favorites': (context) => const FavoritesScreen(),
          '/express-checkout': (context) => const ExpressCheckoutScreen(),
        },
      ),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mini Mercado Ya'),
        backgroundColor: Colors.green,
        actions: [
          // Badge del carrito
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
                    constraints: const BoxConstraints(
                      minWidth: 16,
                      minHeight: 16,
                    ),
                    child: Text(
                      cartProvider.itemCount.toString(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.storefront, size: 80, color: Colors.green),
            const SizedBox(height: 20),
            const Text(
              'Bienvenido a Mini Mercado Ya',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/catalog');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
              ),
              child: const Text('Ver Catálogo', style: TextStyle(fontSize: 18)),
            ),
          ],
        ),
      ),
    );
  }
}*/










import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'firebase_options.dart';

// Importaciones de providers
import 'providers/product_provider.dart';
import 'providers/favorites_provider.dart';
import 'providers/lists_provider.dart';
import 'providers/order_provider.dart';
import 'providers/cart_provider.dart'; // NUEVO: Añade esta línea

// Importaciones de pantallas
import 'ui/screens/customer/catalog_screen.dart';
import 'ui/screens/customer/favorites_screen.dart';
import 'ui/screens/customer/lists_screen.dart';
import 'ui/screens/customer/express_checkout_screen.dart'; // NUEVO: Añade esta línea
import 'ui/screens/customer/stock_screen.dart';
import 'ui/screens/encargado/express_orders_screen.dart';
import 'ui/screens/admin/admin_stock_screen.dart';
import 'ui/screens/repartidor/delivery_screen.dart';
import 'ui/screens/gestor/metrics_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ProductProvider()),
        ChangeNotifierProvider(create: (_) => FavoritesProvider()),
        ChangeNotifierProvider(create: (_) => ListsProvider()),
        ChangeNotifierProvider(create: (_) => OrderProvider()),
        ChangeNotifierProvider(create: (_) => CartProvider()), // NUEVO: Añade esta línea
      ],
      child: MaterialApp(
        title: 'Mini Mercado Ya',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: Colors.green,
          useMaterial3: true,
        ),
        initialRoute: '/',
        routes: {
          '/': (context) => const HomeScreen(),
          '/catalog': (context) => const CatalogScreen(),
          '/favorites': (context) => const FavoritesScreen(),
          '/lists': (context) => const ListsScreen(),
          '/express-checkout': (context) => const ExpressCheckoutScreen(), // NUEVO: Añade esta línea
          '/stock': (context) => const StockScreen(),
          '/express-orders': (context) => const ExpressOrdersScreen(),
          '/admin-stock': (context) => const AdminStockScreen(),
          '/delivery': (context) => const DeliveryScreen(),
          '/metrics': (context) => const MetricsScreen(),
        },
      ),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context); // NUEVO: Añade esta línea
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mini Mercado Ya'),
        backgroundColor: Colors.green,
        actions: [
          // NUEVO: Añade el badge del carrito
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
                    constraints: const BoxConstraints(
                      minWidth: 16,
                      minHeight: 16,
                    ),
                    child: Text(
                      cartProvider.itemCount.toString(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.green),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Mini Mercado Ya',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    'Pedidos express 30-60 min',
                    style: TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),
            
            // Cliente
            const ListTile(title: Text('CLIENTE', style: TextStyle(fontWeight: FontWeight.bold))),
            ListTile(
              leading: const Icon(Icons.storefront),
              title: const Text('Catálogo'),
              onTap: () => Navigator.pushNamed(context, '/catalog'),
            ),
            ListTile(
              leading: const Icon(Icons.favorite),
              title: const Text('Favoritos'),
              onTap: () => Navigator.pushNamed(context, '/favorites'),
            ),
            ListTile(
              leading: const Icon(Icons.list),
              title: const Text('Mis Listas'),
              onTap: () => Navigator.pushNamed(context, '/lists'),
            ),
            ListTile(
              leading: const Icon(Icons.bolt),
              title: const Text('Pedido Express'),
              onTap: () => Navigator.pushNamed(context, '/express-checkout'),
            ),
            ListTile(
              leading: const Icon(Icons.inventory),
              title: const Text('Ver Stock'),
              onTap: () => Navigator.pushNamed(context, '/stock'),
            ),
            
            const Divider(),
            
            // Encargado
            const ListTile(title: Text('ENCARGADO', style: TextStyle(fontWeight: FontWeight.bold))),
            ListTile(
              leading: const Icon(Icons.event_available),
              title: const Text('Pedidos Express'),
              onTap: () => Navigator.pushNamed(context, '/express-orders'),
            ),
            
            // Admin
            const ListTile(title: Text('ADMINISTRADOR', style: TextStyle(fontWeight: FontWeight.bold))),
            ListTile(
              leading: const Icon(Icons.manage_accounts),
              title: const Text('Gestión de Stock'),
              onTap: () => Navigator.pushNamed(context, '/admin-stock'),
            ),
            
            // Repartidor
            const ListTile(title: Text('REPARTIDOR', style: TextStyle(fontWeight: FontWeight.bold))),
            ListTile(
              leading: const Icon(Icons.delivery_dining),
              title: const Text('Entregas'),
              onTap: () => Navigator.pushNamed(context, '/delivery'),
            ),
            
            // Gestor
            const ListTile(title: Text('GESTOR', style: TextStyle(fontWeight: FontWeight.bold))),
            ListTile(
              leading: const Icon(Icons.analytics),
              title: const Text('Métricas'),
              onTap: () => Navigator.pushNamed(context, '/metrics'),
            ),
          ],
        ),
      ),
      body: _buildHomeBody(context),
    );
  }

  Widget _buildHomeBody(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Banner
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.green[50],
              borderRadius: BorderRadius.circular(15),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '¡Bienvenido!',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  'Pedidos express en 30-60 minutos • Stock en tiempo real',
                  style: TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 30),
          
          // Botones principales
          Expanded(
            child: GridView(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                childAspectRatio: 1.2,
              ),
              children: [
                _buildFeatureCard(
                  icon: Icons.storefront,
                  title: 'Catálogo',
                  subtitle: 'Ver productos',
                  color: Colors.green,
                  onTap: () => Navigator.pushNamed(context, '/catalog'),
                ),
                _buildFeatureCard(
                  icon: Icons.favorite,
                  title: 'Favoritos',
                  subtitle: 'Productos frecuentes',
                  color: Colors.red,
                  onTap: () => Navigator.pushNamed(context, '/favorites'),
                ),
                _buildFeatureCard(
                  icon: Icons.bolt,
                  title: 'Express',
                  subtitle: '30-60 min',
                  color: Colors.orange,
                  onTap: () => Navigator.pushNamed(context, '/express-checkout'),
                ),
                _buildFeatureCard(
                  icon: Icons.list,
                  title: 'Listas',
                  subtitle: 'Compras recurrentes',
                  color: Colors.blue,
                  onTap: () => Navigator.pushNamed(context, '/lists'),
                ),
                _buildFeatureCard(
                  icon: Icons.inventory,
                  title: 'Stock',
                  subtitle: 'Disponibilidad',
                  color: Colors.purple,
                  onTap: () => Navigator.pushNamed(context, '/stock'),
                ),
                _buildFeatureCard(
                  icon: Icons.analytics,
                  title: 'Métricas',
                  subtitle: 'Estadísticas',
                  color: Colors.teal,
                  onTap: () => Navigator.pushNamed(context, '/metrics'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 3,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: color, size: 30),
              ),
              const SizedBox(height: 10),
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 5),
              Text(
                subtitle,
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: 12,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
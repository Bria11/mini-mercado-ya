/*import 'package:flutter/material.dart';

import '../ui/screens/customer/catalog_screen.dart';
import '../ui/screens/customer/favorites_screen.dart';
import '../ui/screens/customer/lists_screen.dart';
import '../ui/screens/customer/express_checkout_screen.dart';

import '../ui/screens/encargado/express_orders_screen.dart';
import '../ui/screens/admin/admin_stock_screen.dart';
import '../ui/screens/repartidor/delivery_screen.dart';
import '../ui/screens/gestor/metrics_screen.dart';

class AppRoutes {
  static const catalog = '/';
  static const favorites = '/favorites';
  static const lists = '/lists';
  static const expressCheckout = '/express-checkout';
  static const expressOrders = '/express-orders';
  static const adminStock = '/admin-stock';
  static const delivery = '/delivery';
  static const metrics = '/metrics';

  static Map<String, WidgetBuilder> routes = {
    catalog: (_) => const CatalogScreen(),
    favorites: (_) => const FavoritesScreen(),
    lists: (_) => const ListsScreen(),
    expressCheckout: (_) => const ExpressCheckoutScreen(),
    expressOrders: (_) => const ExpressOrdersScreen(),
    adminStock: (_) => const AdminStockScreen(),
    delivery: (_) => const DeliveryScreen(),
    metrics: (_) => const MetricsScreen(),
  };
}*/


import 'package:flutter/material.dart';
import '../ui/screens/customer/catalog_screen.dart';
import '../ui/screens/customer/favorites_screen.dart';
import '../ui/screens/customer/lists_screen.dart';
import '../ui/screens/customer/express_checkout_screen.dart';
import '../ui/screens/encargado/express_orders_screen.dart';
import '../ui/screens/admin/admin_stock_screen.dart';
import '../ui/screens/repartidor/delivery_screen.dart';
import '../ui/screens/gestor/metrics_screen.dart';

class AppRoutes {
  static const catalog = '/';
  static const favorites = '/favorites';
  static const lists = '/lists';
  static const expressCheckout = '/express-checkout';
  static const expressOrders = '/express-orders';
  static const adminStock = '/admin-stock';
  static const delivery = '/delivery';
  static const metrics = '/metrics';

  static Map<String, WidgetBuilder> get routes {
    return {
      catalog: (context) => const CatalogScreen(),
      favorites: (context) => const FavoritesScreen(),
      lists: (context) => const ListsScreen(),
      expressCheckout: (context) => const ExpressCheckoutScreen(),
      expressOrders: (context) => const ExpressOrdersScreen(),
      adminStock: (context) => const AdminStockScreen(),
      delivery: (context) => const DeliveryScreen(),
      metrics: (context) => const MetricsScreen(),
    };
  }
}

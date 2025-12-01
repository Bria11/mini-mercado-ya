import 'package:flutter/foundation.dart';

class ShoppingList {
  final String id;
  final String name;
  final List<ShoppingListItem> items;
  final DateTime createdAt;

  ShoppingList({
    required this.id,
    required this.name,
    required this.items,
    required this.createdAt,
  });
}

class ShoppingListItem {
  final String productId;
  final String productName;
  final int quantity;

  ShoppingListItem({
    required this.productId,
    required this.productName,
    required this.quantity,
  });
}

class ListsProvider with ChangeNotifier {
  final List<ShoppingList> _shoppingLists = [];

  List<ShoppingList> get shoppingLists => _shoppingLists;

  void createNewList(String name) {
    final newList = ShoppingList(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: name,
      items: [],
      createdAt: DateTime.now(),
    );
    _shoppingLists.add(newList);
    notifyListeners();
  }

  void addItemToList(String listId, ShoppingListItem item) {
    final index = _shoppingLists.indexWhere((list) => list.id == listId);
    if (index != -1) {
      _shoppingLists[index].items.add(item);
      notifyListeners();
    }
  }

  void removeList(String listId) {
    _shoppingLists.removeWhere((list) => list.id == listId);
    notifyListeners();
  }
}
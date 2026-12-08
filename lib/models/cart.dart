import 'package:flutter/foundation.dart';

import 'product.dart';

class Cart extends ChangeNotifier {
  final Map<Product, int> _items = {};
  Map<Product, int> get items => Map.unmodifiable(_items);
  int get count => _items.values.fold(0, (sum, quantity) => sum + quantity);
  int get total => _items.entries.fold(
    0,
    (sum, entry) => sum + entry.key.price * entry.value,
  );

  void add(Product product) {
    _items.update(product, (value) => value + 1, ifAbsent: () => 1);
    notifyListeners();
  }

  void decrease(Product product) {
    final quantity = _items[product];
    if (quantity == null) return;
    if (quantity == 1) {
      _items.remove(product);
    } else {
      _items[product] = quantity - 1;
    }
    notifyListeners();
  }

  void remove(Product product) {
    if (_items.remove(product) != null) notifyListeners();
  }
}

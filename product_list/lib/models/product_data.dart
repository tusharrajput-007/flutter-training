import 'dart:collection';

import 'package:material_ui/material_ui.dart';

import 'product.dart';

class ProductData extends ChangeNotifier {
  final List<Product> _products = [];

  UnmodifiableListView<Product> get products {
    return UnmodifiableListView(_products);
  }

  int get productCount {
    return _products.length;
  }

  void addProduct(Product product) {
    _products.add(product);
    notifyListeners();
  }

  void updateProduct(int index, Product product) {
    _products[index] = product;
    notifyListeners();
  }
}

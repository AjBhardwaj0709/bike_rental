import 'package:flutter/material.dart';

import '../models/product_model.dart';

class SearchProvider extends ChangeNotifier {
  List<ProductModel> _filteredProducts = [];

  List<ProductModel> get filteredProducts => _filteredProducts;

  void filterProducts(String query, List<ProductModel> products) {
    if (query.trim().isEmpty) {
      _filteredProducts = List.from(products);
    } else {
      _filteredProducts = products.where((product) {
        return product.title.toLowerCase().contains(query.toLowerCase());
      }).toList();
    }

    notifyListeners();
  }
}

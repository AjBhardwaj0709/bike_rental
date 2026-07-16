import 'package:flutter/material.dart';

import '../models/product_model.dart';
import '../services/product_service.dart';

class ProductProvider extends ChangeNotifier {
  final ProductService _service = ProductService();

  List<ProductModel> _products = [];
  List<ProductModel> _filteredProducts = [];

  bool _isLoading = false;
  String? _error;

  List<ProductModel> get products => _filteredProducts;

  bool get isLoading => _isLoading;

  String? get error => _error;

  Future<void> fetchProducts() async {
    try {
      _isLoading = true;
      _error = null;

      notifyListeners();

      _products = await _service.fetchProducts();

      _filteredProducts = List.from(_products);
    } catch (e) {
      _error = e.toString();
    }

    _isLoading = false;

    notifyListeners();
  }

  void search(String query) {
    if (query.trim().isEmpty) {
      _filteredProducts = List.from(_products);
    } else {
      _filteredProducts = _products.where((product) {
        return product.title.toLowerCase().contains(query.toLowerCase());
      }).toList();
    }

    notifyListeners();
  }

  Future<void> refresh() async {
    await fetchProducts();
  }
}

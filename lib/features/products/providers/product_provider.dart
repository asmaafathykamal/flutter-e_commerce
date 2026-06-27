import 'package:flutter/material.dart';

import '../models/category_model.dart';
import '../models/product_model.dart';
import '../repositories/product_repository.dart';

class ProductProvider extends ChangeNotifier {
  final ProductRepository _repository = ProductRepository();

  final List<ProductModel> _products = [];

  final List<ProductModel> _allProducts = [];

  final List<CategoryModel> _categories = [];

  bool _isLoading = false;

  bool _isLoadingMore = false;

  String? _error;

  int _skip = 0;

  final int _limit = 20;

  bool _hasMore = true;

  List<ProductModel> get products => _products;

  List<CategoryModel> get categories => _categories;

  bool get isLoading => _isLoading;

  bool get isLoadingMore => _isLoadingMore;

  bool get hasMore => _hasMore;

  String? get error => _error;

  // ================= GET PRODUCTS =================

  Future<void> getProducts() async {
    _isLoading = true;
    _error = null;

    notifyListeners();

    try {
      final result = await _repository.getProducts();

      _allProducts
        ..clear()
        ..addAll(result);

      _products
        ..clear()
        ..addAll(result);

      _skip = result.length;

      _hasMore = false;
    } catch (e) {
      _error = e.toString();
    }

    _isLoading = false;

    notifyListeners();
  }

  // ================= GET ALL PRODUCTS =================

  Future<void> getAllProducts() async {
    await getProducts();
  }

  // ================= GET CATEGORIES =================

  Future<void> getCategories() async {
    try {
      final result = await _repository.getCategories();

      _categories
        ..clear()
        ..addAll(result);

      notifyListeners();
    } catch (e) {
      _error = e.toString();

      notifyListeners();
    }
  }

  // ================= LOAD MORE =================

  Future<void> loadMoreProducts() async {
    if (_isLoadingMore || !_hasMore) return;

    _isLoadingMore = true;

    notifyListeners();

    try {
      final result = await _repository.getMoreProducts(
        skip: _skip,
        limit: _limit,
      );

      if (result.isEmpty) {
        _hasMore = false;
      } else {
        _allProducts.addAll(result);
        _products.addAll(result);

        _skip += result.length;
      }
    } catch (e) {
      _error = e.toString();
    }

    _isLoadingMore = false;

    notifyListeners();
  }

  // ================= SEARCH =================

  void searchProducts(String query) {
    final searchQuery = query.trim().toLowerCase();

    if (searchQuery.isEmpty) {
      _products
        ..clear()
        ..addAll(_allProducts);
    } else {
      final filteredProducts = _allProducts.where((product) {
        return product.title.toLowerCase().contains(searchQuery);
      }).toList();

      _products
        ..clear()
        ..addAll(filteredProducts);
    }

    notifyListeners();
  }

  // ================= CATEGORY =================

  Future<void> getProductsByCategory(String category) async {
    _isLoading = true;

    _error = null;

    notifyListeners();

    try {
      final result = await _repository.getProductsByCategory(category);

      _products
        ..clear()
        ..addAll(result);
    } catch (e) {
      _error = e.toString();
    }

    _isLoading = false;

    notifyListeners();
  }
}

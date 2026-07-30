import 'package:flutter/material.dart';
import 'package:mybagwh/core/database/database_helper.dart';
import 'package:mybagwh/core/network/network_info.dart';
import 'package:mybagwh/features/product/data/bag_catalog.dart';
import 'package:mybagwh/features/product/data/datasources/product_local_datasource.dart';
import 'package:mybagwh/features/product/data/datasources/product_remote_datasource.dart';
import 'package:mybagwh/features/product/data/repositories/product_repository_impl.dart';
import 'package:mybagwh/features/product/domain/entities/product.dart';

class ProductProvider extends ChangeNotifier {
  final NetworkInfo networkInfo;
  final DatabaseHelper dbHelper;

  late final ProductRepositoryImpl _repository;

  List<Product> _products = [];
  List<Product> _filteredProducts = [];
  Product? _selectedProduct;
  bool _isLoading = false;
  String? _error;
  String _selectedCategory = 'Semua';
  String _searchQuery = '';
  final Set<String> _favoriteIds = {};

  ProductProvider({required this.networkInfo, required this.dbHelper}) {
    _repository = ProductRepositoryImpl(
      remoteDatasource: ProductRemoteDatasource(),
      localDatasource: ProductLocalDatasource(dbHelper: dbHelper),
      networkInfo: networkInfo,
    );
  }

  List<Product> get products => _filteredProducts;
  List<Product> get allProducts => _products;
  Product? get selectedProduct => _selectedProduct;
  bool get isLoading => _isLoading;
  String? get error => _error;
  String get selectedCategory => _selectedCategory;
  String get searchQuery => _searchQuery;
  Set<String> get favoriteIds => _favoriteIds;

  static const Set<String> _bagCategories = {
    'tote',
    'handbag',
    'crossbody',
    'backpack',
    'shoulder bag',
    'sling bag',
    'travel',
  };

  static bool _isBag(Product product) {
    final category = product.category.trim().toLowerCase();
    return _bagCategories.contains(category) &&
        product.imageUrl != null &&
        product.imageUrl!.trim().isNotEmpty;
  }

  Future<void> fetchProducts() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final storedProducts = await _repository.getAllProducts();
      _products = storedProducts.where(_isBag).toList();

      if (_products.isEmpty) {
        _products = List<Product>.from(BagCatalog.products);
      }

      _applyFilters();
    } catch (_) {
      _products = List<Product>.from(BagCatalog.products);
      _applyFilters();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchProductDetail(String id) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final index = _products.indexWhere((product) => product.id == id);
      if (index >= 0) {
        _selectedProduct = _products[index];
      } else {
        _selectedProduct = await _repository.getProductById(id);
      }
    } catch (error) {
      _error = 'Gagal memuat detail tas: $error';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void setCategory(String category) {
    _selectedCategory = category;
    _applyFilters();
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    _applyFilters();
    notifyListeners();
  }

  void _applyFilters() {
    _filteredProducts = List<Product>.from(_products);

    final category = _selectedCategory.trim().toLowerCase();
    if (category.isNotEmpty && category != 'semua' && category != 'all') {
      _filteredProducts = _filteredProducts.where((product) {
        return product.category.toLowerCase().contains(category);
      }).toList();
    }

    final query = _searchQuery.trim().toLowerCase();
    if (query.isNotEmpty) {
      _filteredProducts = _filteredProducts.where((product) {
        return product.name.toLowerCase().contains(query) ||
            product.description.toLowerCase().contains(query) ||
            product.category.toLowerCase().contains(query);
      }).toList();
    }

    _filteredProducts.sort((a, b) {
      final soldComparison = b.soldCount.compareTo(a.soldCount);
      return soldComparison != 0
          ? soldComparison
          : b.rating.compareTo(a.rating);
    });
  }

  void clearSelectedProduct() {
    _selectedProduct = null;
  }

  void resetFilters() {
    _selectedCategory = 'Semua';
    _searchQuery = '';
    _applyFilters();
    notifyListeners();
  }

  bool isFavorite(String id) => _favoriteIds.contains(id);

  void toggleFavorite(String id) {
    if (!_favoriteIds.remove(id)) {
      _favoriteIds.add(id);
    }
    notifyListeners();
  }

  List<Product> get favoriteProducts {
    return _products
        .where((product) => _favoriteIds.contains(product.id))
        .toList();
  }
}

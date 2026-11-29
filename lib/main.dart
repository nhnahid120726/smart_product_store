// ============================================================================
// FILE: lib/main.dart
// ROLE: Core Backend, Models, DummyJSON API Client (100+ Products) & Providers
// ============================================================================

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';

import 'ui.dart';

// ============================================================================
// SECTION 1: CONSTANTS & CONFIGURATION (DUMMYJSON API)
// ============================================================================

// DummyJSON API: Offers 194+ realistic products across 24+ categories
const String kBaseUrl = 'https://dummyjson.com';
const String kCartBox = 'smart_store_cart_box';
const String kFavoritesBox = 'smart_store_favorites_box';

// ============================================================================
// SECTION 2: DATA MODELS
// ============================================================================

class Rating {
  final double rate;
  final int count;

  const Rating({required this.rate, required this.count});

  factory Rating.fromJson(Map<String, dynamic> json) {
    return Rating(
      rate: (json['rate'] as num?)?.toDouble() ?? 0.0,
      count: (json['count'] as num?)?.toInt() ?? 0,
    );
  }

  Map<String, dynamic> toJson() => {'rate': rate, 'count': count};
}

class Product {
  final int id;
  final String title;
  final double price;
  final String description;
  final String category;
  final String image;
  final Rating rating;

  const Product({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.category,
    required this.image,
    required this.rating,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    // Dynamic rating parser (Supports both DummyJSON & standard rating structures)
    Rating parsedRating;
    if (json['rating'] is Map<String, dynamic>) {
      parsedRating = Rating.fromJson(json['rating'] as Map<String, dynamic>);
    } else if (json['rating'] is num) {
      final rateValue = (json['rating'] as num).toDouble();
      final countValue = json['stock'] is num
          ? (json['stock'] as num).toInt()
          : (json['reviews'] is List ? (json['reviews'] as List).length : 35);
      parsedRating = Rating(rate: rateValue, count: countValue);
    } else {
      parsedRating = const Rating(rate: 4.5, count: 25);
    }

    return Product(
      id: json['id'] as int,
      title: json['title'] as String? ?? 'Premium Product',
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      description: json['description'] as String? ?? '',
      category: json['category'] as String? ?? 'General',
      // DummyJSON uses 'thumbnail' for clean card images
      image: json['thumbnail'] as String? ??
          (json['image'] as String? ?? ''),
      rating: parsedRating,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'price': price,
    'description': description,
    'category': category,
    'image': image,
    'rating': rating.toJson(),
  };
}

class CartItem {
  final Product product;
  int quantity;

  CartItem({required this.product, this.quantity = 1});

  double get totalPrice => product.price * quantity;
}

// ============================================================================
// SECTION 3: MANUAL HIVE TYPE ADAPTERS (Zero Generated Files)
// ============================================================================

class ProductAdapter extends TypeAdapter<Product> {
  @override
  final int typeId = 1;

  @override
  Product read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Product(
      id: fields[0] as int,
      title: fields[1] as String,
      price: (fields[2] as num).toDouble(),
      description: fields[3] as String,
      category: fields[4] as String,
      image: fields[5] as String,
      rating: Rating(
        rate: (fields[6] as num).toDouble(),
        count: fields[7] as int,
      ),
    );
  }

  @override
  void write(BinaryWriter writer, Product obj) {
    writer
      ..writeByte(8)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.title)
      ..writeByte(2)
      ..write(obj.price)
      ..writeByte(3)
      ..write(obj.description)
      ..writeByte(4)
      ..write(obj.category)
      ..writeByte(5)
      ..write(obj.image)
      ..writeByte(6)
      ..write(obj.rating.rate)
      ..writeByte(7)
      ..write(obj.rating.count);
  }
}

class CartItemAdapter extends TypeAdapter<CartItem> {
  @override
  final int typeId = 2;

  @override
  CartItem read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return CartItem(
      product: fields[0] as Product,
      quantity: fields[1] as int,
    );
  }

  @override
  void write(BinaryWriter writer, CartItem obj) {
    writer
      ..writeByte(2)
      ..writeByte(0)
      ..write(obj.product)
      ..writeByte(1)
      ..write(obj.quantity);
  }
}

// ============================================================================
// SECTION 4: REST API SERVICE (DUMMYJSON CLIENT)
// ============================================================================

class ApiService {
  final http.Client client;

  ApiService({http.Client? client}) : client = client ?? http.Client();

  Future<dynamic> _get(String endpoint) async {
    try {
      final uri = Uri.parse('$kBaseUrl$endpoint');
      final response = await client
          .get(uri)
          .timeout(const Duration(seconds: 15));

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw HttpException(
            'Server returned error code: ${response.statusCode}');
      }
    } on SocketException {
      throw const SocketException('No Internet connection. Please try again.');
    } on TimeoutException {
      throw TimeoutException('Connection timed out. Check your network.');
    }
  }

  // Fetch up to 100 products at once (loads instantly)
  Future<List<Product>> getProducts() async {
    final data = await _get('/products?limit=100') as Map<String, dynamic>;
    final list = data['products'] as List<dynamic>;
    return list.map((item) => Product.fromJson(item as Map<String, dynamic>)).toList();
  }

  Future<Product> getProductById(int id) async {
    final data = await _get('/products/$id') as Map<String, dynamic>;
    return Product.fromJson(data);
  }

  // Fetch all 24+ category names
  Future<List<String>> getCategories() async {
    final data = await _get('/products/category-list');
    if (data is List) {
      return data.map((e) {
        if (e is Map) {
          return (e['slug'] ?? e['name']).toString();
        }
        return e.toString();
      }).toList();
    }
    return [];
  }

  // Fetch products under specific category
  Future<List<Product>> getProductsByCategory(String category) async {
    final encoded = Uri.encodeComponent(category.toLowerCase());
    final data =
    await _get('/products/category/$encoded') as Map<String, dynamic>;
    final list = data['products'] as List<dynamic>;
    return list.map((item) => Product.fromJson(item as Map<String, dynamic>)).toList();
  }
}

// ============================================================================
// SECTION 5: REPOSITORY LAYER
// ============================================================================

class ProductRepository {
  final ApiService apiService;

  ProductRepository({required this.apiService});

  Future<List<Product>> fetchAllProducts() => apiService.getProducts();

  Future<List<String>> fetchAllCategories() => apiService.getCategories();

  Future<List<Product>> fetchProductsByCategory(String category) =>
      apiService.getProductsByCategory(category);
}

// ============================================================================
// SECTION 6: STATE PROVIDERS
// ============================================================================

class NavigationProvider extends ChangeNotifier {
  int _currentIndex = 0;

  int get currentIndex => _currentIndex;

  void setIndex(int index) {
    if (_currentIndex != index) {
      _currentIndex = index;
      notifyListeners();
    }
  }
}

class ProductProvider extends ChangeNotifier {
  final ProductRepository repository;

  List<Product> _products = [];
  bool _isLoading = false;
  String? _errorMessage;
  String _searchQuery = '';
  String _selectedCategory = 'All';

  ProductProvider({required this.repository});

  List<Product> get products => _products;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  String get searchQuery => _searchQuery;
  String get selectedCategory => _selectedCategory;

  List<Product> get filteredProducts {
    return _products.where((product) {
      final matchesCategory = _selectedCategory == 'All' ||
          product.category.toLowerCase() == _selectedCategory.toLowerCase();
      final matchesSearch = product.title
          .toLowerCase()
          .contains(_searchQuery.trim().toLowerCase());
      return matchesCategory && matchesSearch;
    }).toList();
  }

  Future<void> fetchProducts() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _products = await repository.fetchAllProducts();
    } catch (e) {
      _errorMessage = e.toString().replaceAll('Exception:', '').trim();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void setSelectedCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }
}

class CategoryProvider extends ChangeNotifier {
  final ProductRepository repository;

  List<String> _categories = [];
  bool _isLoading = false;
  String? _errorMessage;

  String? _selectedCategory;
  List<Product> _categoryProducts = [];
  bool _isProductsLoading = false;

  CategoryProvider({required this.repository});

  List<String> get categories => _categories;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  String? get selectedCategory => _selectedCategory;
  List<Product> get categoryProducts => _categoryProducts;
  bool get isProductsLoading => _isProductsLoading;

  Future<void> fetchCategories() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _categories = await repository.fetchAllCategories();
      if (_categories.isNotEmpty && _selectedCategory == null) {
        selectCategory(_categories.first);
      }
    } catch (e) {
      _errorMessage = e.toString().replaceAll('Exception:', '').trim();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> selectCategory(String category) async {
    _selectedCategory = category;
    _isProductsLoading = true;
    notifyListeners();

    try {
      _categoryProducts = await repository.fetchProductsByCategory(category);
    } catch (e) {
      _categoryProducts = [];
    } finally {
      _isProductsLoading = false;
      notifyListeners();
    }
  }
}

class CartProvider extends ChangeNotifier {
  final Box<CartItem> _box;

  CartProvider(this._box);

  List<CartItem> get items => _box.values.toList();

  int get totalCount =>
      _box.values.fold(0, (sum, item) => sum + item.quantity);

  double get subtotal =>
      _box.values.fold(0.0, (sum, item) => sum + item.totalPrice);

  double get shippingFee => subtotal > 100.0 || subtotal == 0.0 ? 0.0 : 9.99;

  double get totalAmount => subtotal + shippingFee;

  bool isInCart(int productId) => _box.containsKey(productId);

  int getQuantity(int productId) {
    return _box.get(productId)?.quantity ?? 0;
  }

  Future<void> addToCart(Product product, {int quantity = 1}) async {
    if (_box.containsKey(product.id)) {
      final current = _box.get(product.id)!;
      current.quantity += quantity;
      await _box.put(product.id, current);
    } else {
      await _box.put(
        product.id,
        CartItem(product: product, quantity: quantity),
      );
    }
    notifyListeners();
  }

  Future<void> updateQuantity(int productId, int delta) async {
    if (!_box.containsKey(productId)) return;
    final item = _box.get(productId)!;
    final newQuantity = item.quantity + delta;

    if (newQuantity <= 0) {
      await _box.delete(productId);
    } else {
      item.quantity = newQuantity;
      await _box.put(productId, item);
    }
    notifyListeners();
  }

  Future<void> removeFromCart(int productId) async {
    await _box.delete(productId);
    notifyListeners();
  }

  Future<void> clearCart() async {
    await _box.clear();
    notifyListeners();
  }
}

class FavoriteProvider extends ChangeNotifier {
  final Box<Product> _box;

  FavoriteProvider(this._box);

  List<Product> get favorites => _box.values.toList();

  bool isFavorite(int productId) => _box.containsKey(productId);

  int get count => _box.length;

  Future<void> toggleFavorite(Product product) async {
    if (_box.containsKey(product.id)) {
      await _box.delete(product.id);
    } else {
      await _box.put(product.id, product);
    }
    notifyListeners();
  }

  Future<void> removeFavorite(int productId) async {
    await _box.delete(productId);
    notifyListeners();
  }
}

// ============================================================================
// SECTION 7: APP BOOTSTRAP
// ============================================================================

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Hive Local Database
  await Hive.initFlutter();

  // Register Adapters
  Hive.registerAdapter(ProductAdapter());
  Hive.registerAdapter(CartItemAdapter());

  // Open Persistent Storage Boxes
  final cartBox = await Hive.openBox<CartItem>(kCartBox);
  final favoritesBox = await Hive.openBox<Product>(kFavoritesBox);

  // Initialize Services & Repositories
  final apiService = ApiService();
  final repository = ProductRepository(apiService: apiService);

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => NavigationProvider()),
        ChangeNotifierProvider(
          create: (_) => ProductProvider(repository: repository),
        ),
        ChangeNotifierProvider(
          create: (_) => CategoryProvider(repository: repository),
        ),
        ChangeNotifierProvider(create: (_) => CartProvider(cartBox)),
        ChangeNotifierProvider(create: (_) => FavoriteProvider(favoritesBox)),
      ],
      child: const SmartProductStoreApp(),
    ),
  );
}
import 'package:flutter/foundation.dart';
import '../services/product_service.dart';
import '../models/product.dart';

class ProductViewModel extends ChangeNotifier {
  final ProductService _service = ProductService();

  bool isLoading = false;
  String? errorMessage;

  final List<Product> items = [];

  Future<void> loadProducts() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      final result = await _service.fetchProducts();
      items
        ..clear()
        ..addAll(result);
    } catch (e) {
      errorMessage = 'Falha ao carregar produtos: $e';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
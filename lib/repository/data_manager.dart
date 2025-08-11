import 'package:flutter/cupertino.dart';

import '../dataProvider/model/category_model.dart';
import '../dataProvider/model/product_response.dart' show Product, ProductResponse;
import '../dataProvider/network/network_api_client.dart';

class DataManager {
  final ApiClient _apiClient;

  DataManager(this._apiClient);

  Future<ProductResponse> getProducts({int limit = 10, int skip = 0}) async {
    try {
      return await _apiClient.fetchProducts(limit: limit, skip: skip);
    } catch (e) {
      debugPrint('DataManager - getProducts error: $e');
      rethrow;
    }
  }

  Future<List<CategoryModel>> getCategories() async {
    try {
      return await _apiClient.fetchCategories();
    } catch (e) {
      debugPrint('DataManager - getCategories error: $e');
      rethrow;
    }
  }

  Future<ProductResponse> getProductsByCategory(String categorySlug, {int limit = 10, int skip = 0}) async {
    try {
      return await _apiClient.fetchProductsByCategory(categorySlug, limit: limit, skip: skip);
    } catch (e) {
      debugPrint('DataManager - getProductsByCategory error: $e');
      rethrow;
    }
  }

  Future<Product> getProductById(int productId) async {
    try {
      return await _apiClient.fetchProductById(productId);
    } catch (e) {
      debugPrint('DataManager - getProductById error: $e');
      rethrow;
    }
  }
}
import 'package:dio/dio.dart';
import 'package:mt_test_task/helper/constant/constants_resource.dart';

import '../model/category_model.dart';
import '../model/product_response.dart';
import 'exceptions.dart';

class ApiClient {
  final Dio _dio;

  ApiClient({Dio? dio})
    : _dio =
          dio ??
          Dio(
            BaseOptions(
              baseUrl: ConstantsResource.BASE_URL,
              connectTimeout: const Duration(seconds: 15),
              receiveTimeout: const Duration(seconds: 15),
            ),
          );

  Future<ProductResponse> fetchProducts({int limit = 10, int skip = 0}) async {
    try {
      final response = await _dio.get(
        '/products',
        queryParameters: {'limit': limit, 'skip': skip},
      );

      if (response.data == null) {
        throw Exception('No data received');
      }

      return ProductResponse.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw Exception('Failed to fetch products: $e');
    }
  }

  Future<List<CategoryModel>> fetchCategories() async {
    try {
      final response = await _dio.get('/products/categories');

      if (response.data == null || response.data is! List) {
        throw Exception('Invalid categories data received');
      }

      final data = response.data as List;
      return data.map((e) => CategoryModel.fromJson(e)).toList();
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw Exception('Failed to fetch categories: $e');
    }
  }

  Future<ProductResponse> fetchProductsByCategory(
    String categorySlug, {
    int limit = 10,
    int skip = 0,
  }) async {
    try {
      if (categorySlug.trim().isEmpty) {
        throw Exception('Category slug cannot be empty');
      }

      final response = await _dio.get(
        '/products/category/$categorySlug',
        queryParameters: {'limit': limit, 'skip': skip},
      );

      if (response.data == null) {
        throw Exception('No data received for category');
      }

      return ProductResponse.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw Exception('Failed to fetch products by category: $e');
    }
  }

  Future<Product> fetchProductById(int productId) async {
    try {
      if (productId <= 0) {
        throw Exception('Invalid product ID');
      }

      final response = await _dio.get('/products/$productId');

      if (response.data == null) {
        throw Exception('No product data received');
      }

      return Product.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw Exception('Failed to fetch product: $e');
    }
  }

  ApiException _handleDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.receiveTimeout:
        return ApiException('Request timeout. Please try again.');
      case DioExceptionType.connectionError:
        return ApiException('No internet connection.');
      case DioExceptionType.badResponse:
        final statusCode = error.response?.statusCode;
        final message = error.response?.statusMessage ?? 'Unknown error';
        return ApiException(message, statusCode);
      default:
        return ApiException('Unexpected network error.');
    }
  }

}



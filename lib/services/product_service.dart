import 'package:dio/dio.dart';

import '../core/constants/api_constants.dart';
import '../core/network/api_service.dart';
import '../models/product_model.dart';

class ProductService {
  Future<List<ProductModel>> fetchProducts() async {
    try {
      final Response response = await ApiService.dio.get(ApiConstants.products);

      if (response.statusCode == 200) {
        final List data = response.data;

        return data.map((json) => ProductModel.fromJson(json)).toList();
      } else {
        throw Exception("Failed to load products");
      }
    } on DioException catch (e) {
      throw Exception(_handleDioError(e));
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  String _handleDioError(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
        return "Connection timeout";

      case DioExceptionType.sendTimeout:
        return "Send timeout";

      case DioExceptionType.receiveTimeout:
        return "Receive timeout";

      case DioExceptionType.badResponse:
        return "Server error: ${e.response?.statusCode}";

      case DioExceptionType.cancel:
        return "Request cancelled";

      case DioExceptionType.connectionError:
        return "No internet connection";

      default:
        return "Something went wrong";
    }
  }
}

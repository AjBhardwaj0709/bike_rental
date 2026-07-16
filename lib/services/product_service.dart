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
        print("Type: ${e.type}");
      print("Status Code: ${e.response?.statusCode}");
      print("Message: ${e.message}");
      throw Exception(_handleDioError(e));
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  String _handleDioError(DioException e) {
    if (e.type == DioExceptionType.badResponse) {
      switch (e.response?.statusCode) {
        case 400:
          return "Bad Request";
        case 401:
          return "Unauthorized";
        case 403:
          return "Forbidden";
        case 404:
          return "API Not Found";
        case 500:
          return "Internal Server Error";
        default:
          return "Server Error (${e.response?.statusCode})";
      }
    }

    switch (e.type) {
      case DioExceptionType.connectionTimeout:
        return "Connection Timeout";

      case DioExceptionType.sendTimeout:
        return "Send Timeout";

      case DioExceptionType.receiveTimeout:
        return "Receive Timeout";

      case DioExceptionType.connectionError:
        return "No Internet Connection";

      case DioExceptionType.cancel:
        return "Request Cancelled";

      default:
        return e.message ?? "Something went wrong";
    }
  }
}

import 'package:dio/dio.dart';
import 'package:logger/logger.dart';
import 'package:order_management/core/network/endpoints.dart';
import 'package:order_management/data/model/auth_reponse_model.dart';
import 'package:order_management/data/model/order_model.dart';
import '../../core/network/api_client.dart';

class AuthService {
  final ApiClient apiClient;
  Logger logger = Logger();

  AuthService(this.apiClient);

  Future<AuthResponseModel> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await apiClient.dio.post(
        ApiConstants.login,
        data: {
          'email': email,
          'password': password,
        },
      );

      final responseData = response.data;

      final Map<String, dynamic> jsonData =
          Map<String, dynamic>.from(responseData);

      final authResponse = AuthResponseModel.fromJson(jsonData);

      if (authResponse.success != true || authResponse.data == null) {
        throw Exception(
          authResponse.message.isNotEmpty
              ? authResponse.message
              : 'Login failed',
        );
      }

      return authResponse;
    } on DioException catch (e) {
      final responseData = e.response?.data;

      if (responseData is Map) {
        throw Exception(
          responseData['message'] ?? 'Authentication failed',
        );
      }

      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout) {
        throw Exception('Connection timeout. Please try again.');
      }

      if (e.type == DioExceptionType.connectionError) {
        throw Exception('Unable to connect to the server.');
      }

      throw Exception('Something went wrong. Please try again.');
    }
  }

  Future<List<OrderModel>> fetchOrders() async {
    try {
      final response = await apiClient.dio.get(
        ApiConstants.orders,
      );

      final responseData = response.data;

      if (responseData is! Map) {
        throw Exception('Invalid server response');
      }

      final jsonData = Map<String, dynamic>.from(responseData);

      if (jsonData['success'] != true) {
        throw Exception(
          jsonData['message'] ?? 'Fetching orders failed',
        );
      }

      final ordersData = jsonData['data'];

      if (ordersData is! List) {
        throw Exception('Invalid orders data format');
      }

      return ordersData
          .map(
            (item) => OrderModel.fromJson(
              Map<String, dynamic>.from(item),
            ),
          )
          .toList();
    } on DioException catch (e) {
      final responseData = e.response?.data;

      if (responseData is Map) {
        throw Exception(
          responseData['message'] ?? 'Fetching orders failed',
        );
      }

      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout) {
        throw Exception('Connection timeout. Please try again.');
      }

      if (e.type == DioExceptionType.connectionError) {
        throw Exception('Unable to connect to the server.');
      }

      throw Exception('Something went wrong. Please try again.');
    }
  }
}

import 'package:dio/dio.dart';
import 'package:logger/logger.dart';
import 'package:order_management/core/network/endpoints.dart';

class ApiClient {
  late final Dio dio;
  Logger logger = Logger();

  ApiClient() {
    dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
        sendTimeout: const Duration(seconds: 15),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          // 'x-mock-match-request-body': 'true',
          // 'x-mock-response-name': 'Successful Login',
        },
      ),
    );

    dio.interceptors.add(
      LogInterceptor(
        request: true,
        requestBody: true,
        responseBody: true,
        error: true,
      ),
    );

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          logger.i('========== API REQUEST ==========');
          logger.i('Method: ${options.method}');
          logger.i('Base URL: ${options.baseUrl}');
          logger.i('Path: ${options.path}');
          logger.i('Full URL: ${options.uri}');
          logger.i('Headers: ${options.headers}');
          logger.i('=================================');

          handler.next(options);
        },
        onError: (error, handler) {
          logger.e('========== API ERROR ==========');
          logger.e('URL: ${error.requestOptions.uri}');
          logger.e('Status Code: ${error.response?.statusCode}');
          logger.e('Response: ${error.response?.data}');
          logger.e('================================');

          handler.next(error);
        },
      ),
    );
  }
}
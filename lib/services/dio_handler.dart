import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class DioHandler {
  static String baseUrl = dotenv.env['BASE_URL'] ?? '';

  static Dio dio = Dio(
    BaseOptions(
      validateStatus: (status) {
        if (status == 401) {
          return true;
        } else if (status == 403) {
          return true;
        } else if (status == 500) {
          return true;
        } else if (status == 400) {
          return true;
        } else if (status == 409) {
          return true;
        }
        return status! >= 200 && status < 300;
      },
    ),
  );

  static Future<dynamic> dioGET({String? endpoint, dynamic queryParams}) async {
    try {
      dio.options.headers.addAll({"content-type": "application/json"});

      Response response = await dio
          .get(baseUrl + endpoint!, queryParameters: queryParams)
          .timeout(const Duration(seconds: 60));

      switch (response.statusCode) {
        case 200:
          return response.data;
        case 400:
          return {
            'error': 'Bad Request',
            'message': response.data['message'] ?? 'Invalid input',
          };
        case 401:
          return {
            'error': 'Unauthorized',
            'message': response.data['message'] ?? 'Invalid credentials',
          };
        case 403:
          return {
            'error': 'Forbidden',
            'message': response.data['message'] ?? 'Resource not found',
          };
        case 404:
          return {
            'error': 'Not Found',
            'message': response.data['message'] ?? 'Resource not found',
          };
        case 500:
          return {
            'error': 'Server Error',
            'message': response.data['message'] ?? 'Internal server error',
          };
        default:
          return {
            'error': 'Unexpected Error',
            'message': 'Something went wrong',
          };
      }
    } catch (e) {
      log("Error $e");
      return {
        'error': 'Network Error',
        'message': '  Failed to connect to the server.',
      };
    }
  }
}

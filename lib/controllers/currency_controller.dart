import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:thoughtbox_currency_conversion/services/dio_handler.dart';

class CurrencyProvider extends ChangeNotifier {
  final String _accessKey = dotenv.env['ACCESS_KEY'] ?? '';
  String _fromCurrency = 'AUD';
  String _toCurrency = 'INR';
  double? convertedAmount;
  double? exchangeRate;
  String? errorMessage;
  bool isLoading = false;
  final List<String> currencies = ['GBP', 'AUD', 'INR'];

  String get fromCurrency => _fromCurrency;
  String get toCurrency => _toCurrency;

  void setFromCurrency(String value) {
    _fromCurrency = value;
    notifyListeners();
  }

  void setToCurrency(String value) {
    _toCurrency = value;
    notifyListeners();
  }

  Future<void> convertCurrency(String from, String to, double amount) async {
    isLoading = true;
    errorMessage = null;
    convertedAmount = null;
    exchangeRate = null;
    notifyListeners();

    try {
      final response = await DioHandler.dioGET(
        endpoint: 'convert',
        queryParams: {
          'access_key': _accessKey,
          'from': from,
          'to': to,
          'amount': amount,
        },
      );
      log('api response $response');
      if (response is Map<String, dynamic>) {
        if (response.containsKey('result') &&
            response['result'] is Map<String, dynamic>) {
          final resultMap = response['result'] as Map<String, dynamic>;
          convertedAmount = resultMap[to] as double?;
          exchangeRate = resultMap['rate'] as double?;
        } else {
          errorMessage =
              'Invalid response format: Missing or invalid result data';
        }
      } else if (response is Map<String, dynamic> &&
          response.containsKey('error')) {
        errorMessage =
            'Conversion failed: ${response['message'] ?? 'Unknown error'}';
      }
    } catch (e) {
      errorMessage = 'Error during conversion: $e';
    }

    isLoading = false;
    notifyListeners();
  }
}

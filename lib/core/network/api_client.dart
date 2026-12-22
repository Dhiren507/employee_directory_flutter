import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:employee_directory/core/constants/app_strings.dart';
import 'package:employee_directory/core/network/api_exception.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

class ApiClient {
  ApiClient._internal() : _client = http.Client();

  static final ApiClient instance = ApiClient._internal();

  final http.Client _client;
  static const Duration _timeout = Duration(seconds: 15);

  Future<Map<String, dynamic>> getJson(String url) async {
    try {
      final uri = Uri.parse(url);
      final response = await _client
          .get(uri, headers: const {'Content-Type': 'application/json'})
          .timeout(_timeout);

      if (response.statusCode >= 200 && response.statusCode < 300) {
        final decoded = jsonDecode(response.body);
        if (decoded is Map<String, dynamic>) {
          return decoded;
        }
        throw const ApiException('Unexpected response format.');
      }

      debugPrint('ApiClient GET $url failed with status ${response.statusCode}');
      throw ApiException(
        'Server error (${response.statusCode}). Please try again.',
        statusCode: response.statusCode,
      );
    } on SocketException catch (e) {
      debugPrint('ApiClient network error: $e');
      throw const ApiException(AppStrings.networkError);
    } on TimeoutException catch (e) {
      debugPrint('ApiClient timeout error: $e');
      throw const ApiException(AppStrings.timeoutError);
    } on FormatException catch (e) {
      debugPrint('ApiClient JSON format error: $e');
      throw const ApiException('Invalid data received from server.');
    }
  }
}

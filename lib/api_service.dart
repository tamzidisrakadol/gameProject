import 'package:dio/dio.dart';

class ApiService {
  static final Dio _dio = Dio();
  static const String baseUrl = 'https://ff196qgp-8000.asse.devtunnels.ms/api';
  static String? _lastCode = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1aWQiOiI0MjAwMCIsImFwcF9pZCI6IjE5ODM2NzQ2MTU2OTQ1MTIxMjgiLCJleHAiOjE3NjE3OTAzMDcsImlhdCI6MTc2MTc4MzEwN30.6LCxP9Dif2kTyLB0pCoZvUjfd1Xcq7MLHK9Cpjp7-v4";

  static Future<Response?> getCode() async {
    try {
      final response = await _dio.get('$baseUrl/getCode?uid=42000');
      print('getCode API Response: ${response.data}');
      print('Status Code: ${response.statusCode}');
      
      // Extract and store the code for later use
      if (response.data != null && response.data['data'] != null) {
        _lastCode = response.data['data']['code'];
        print('Extracted code: $_lastCode');
      }
      
      return response;
    } catch (e) {
      print('getCode API Error: $e');
      return null;
    }
  }

  static Future<Response?> getSSToken() async {
    if (_lastCode == null) {
      print('No code available. Call getCode() first.');
      return null;
    }

    try {
      final response = await _dio.post(
        '$baseUrl/getSSToken',
        data: {'code': _lastCode},
      );
      print('getSSToken API Response: ${response.data}');
      print('Status Code: ${response.statusCode}');
      return response;
    } catch (e) {
      print('getSSToken API Error: $e');
      return null;
    }
  }
}
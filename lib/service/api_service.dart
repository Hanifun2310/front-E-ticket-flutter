import 'package:dio/dio.dart';
import 'package:flutter_application_1/models/requests/login_request_model.dart';
import 'package:flutter_application_1/models/responses/login_response_model.dart';

class ApiService {
  final Dio _dio;
  final String _baseUrl = 'http://localhost:8000';

  ApiService() : _dio = Dio();

  Future<LoginResponseModel> login(LoginRequestModel request) async {
    try {
      final response = await _dio.post(
        '$_baseUrl/api/auth/login',
        data: request.toJson(),
      );
      return LoginResponseModel.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to login: $e');
    }
  }
}
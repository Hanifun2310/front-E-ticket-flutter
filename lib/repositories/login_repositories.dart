import 'package:dartz/dartz.dart';
import 'package:flutter_application_1/models/requests/login_request_model.dart';
import 'package:flutter_application_1/models/responses/login_response_model.dart';
import 'package:flutter_application_1/service/api_service.dart';

class LoginRepository {
  final ApiService _apiService = ApiService();

  Future<Either<String, LoginResponseModel>> login(LoginRequestModel request) async {
    try {
      final result = await _apiService.login(request);
      return Right(result);
    } catch (e) {
      return Left("Login Failed:Periksa username dan password Anda");
    }
  }

}
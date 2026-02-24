import 'package:flutter_application_1/models/requests/login_request_model.dart';

abstract class LoginEvent {}

// Event saat pengguna menekan tombol login
class LoginSubmitted extends LoginEvent {
  final LoginRequestModel request;

  LoginSubmitted(this.request);
}

// Event saat pengguna menekan tombol logout
class LogoutPressed extends LoginEvent {}
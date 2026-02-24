import 'package:flutter_application_1/pages/bloc/login_event.dart';
import 'package:flutter_application_1/pages/bloc/login_state.dart';
import 'package:flutter_application_1/repositories/login_repositories.dart';
import 'package:flutter_application_1/utils/session_manager.dart';
import 'package:bloc/bloc.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final LoginRepository repository;
  final SessionManager sessionManager = SessionManager();

  LoginBloc(this.repository) : super(LoginInitial()) {
    
    // 1. Logika saat LoginSubmitted diterima
    on<LoginSubmitted>((event, emit) async {
      emit(LoginLoading()); // UI jadi loading

      final result = await repository.login(event.request);

      result.fold(
        (error) => emit(LoginFailure(error)), // UI tampilkan error
        (data) async {
          await sessionManager.saveSession(data.token);
          emit(LoginSuccess(data)); // UI pindah halaman
        },
      );
    });

    // 2. Logika saat LogoutPressed diterima
    on<LogoutPressed>((event, emit) async {
      await sessionManager.clearSession();
      emit(LogoutSuccess()); // UI balik ke halaman login
    });
  }
}
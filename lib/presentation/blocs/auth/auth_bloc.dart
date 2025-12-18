import 'package:spendwise/data/repository/auth_repository.dart';
import 'package:spendwise/presentation/blocs/auth/auth_event.dart';
import 'package:spendwise/presentation/blocs/auth/auth_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository authRepository;

  AuthBloc({required this.authRepository}) : super(AuthInitial()) {
    on<AppStarted>(_onAppStarted);
    on<LoginRequest>(_onLoginRequest);
    on<RegisterRequest>(_onRegisterRequest);
    on<LoggedIn>(_onLoggedIn);
    on<LoggedOut>(_onLoggedOut);
  }

  Future<void> _onAppStarted(AppStarted event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      final isLoggedIn = await authRepository.isLoggedIn();
      if (isLoggedIn) {
        emit(AuthAuthenticated());
      } else {
        emit(AuthUnauthenticated());
      }
    } catch (e) {
      emit(AuthUnauthenticated());
    }
  }

  Future<void> _onLoginRequest(
    LoginRequest event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    try {
      final result = await authRepository.login(
        email: event.email,
        password: event.password,
      );

      if (result['success'] == true) {
        emit(AuthAuthenticated());
      } else {
        emit(AuthError(message: result['error'] ?? 'Login failed'));
      }
    } catch (e) {
      emit(AuthError(message: 'An error occurred: ${e.toString()}'));
    }
  }

  Future<void> _onRegisterRequest(
    RegisterRequest event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    try {
      final result = await authRepository.register(
        email: event.email,
        password: event.password,
        name: event.name,
      );

      if (result['success'] == true) {
        emit(AuthAuthenticated());
      } else {
        emit(AuthError(message: result['error'] ?? 'Registration failed'));
      }
    } catch (e) {
      emit(AuthError(message: 'An error occurred: ${e.toString()}'));
    }
  }

  Future<void> _onLoggedIn(LoggedIn event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    await authRepository.saveToken(event.token);
    emit(AuthAuthenticated());
  }

  Future<void> _onLoggedOut(LoggedOut event, Emitter<AuthState> emit) async {
    await authRepository.clearToken();
    emit(AuthUnauthenticated());
  }
}

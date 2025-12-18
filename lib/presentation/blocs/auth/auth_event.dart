abstract class AuthEvent {}

class AppStarted extends AuthEvent {}

class LoginRequest extends AuthEvent {
  final String email;
  final String password;
  LoginRequest({required this.email, required this.password});
}

class RegisterRequest extends AuthEvent {
  final String email;
  final String password;
  final String name;
  RegisterRequest({
    required this.email,
    required this.password,
    required this.name,
  });
}

class LoggedIn extends AuthEvent {
  final String token;
  LoggedIn({required this.token});
}

class LoggedOut extends AuthEvent {}

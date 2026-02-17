part of 'auth_bloc.dart';

sealed class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object> get props => [];
}

class AuthLoginUser extends AuthEvent {
  final String email;
  final String password;

  const AuthLoginUser({required this.email, required this.password});

  @override
  List<Object> get props => [email, password];
}

// 2. Evento: La app inicia y verifica si ya hay sesión (Splash Screen)
class AuthCheckStatus extends AuthEvent {}

// 3. Evento: El usuario cierra sesión
class AuthLogout extends AuthEvent {}
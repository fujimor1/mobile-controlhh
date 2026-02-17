part of 'auth_bloc.dart';

enum AuthStatus { checking, authenticated, notAuthenticated }

class AuthState extends Equatable {
  final AuthStatus status;
  final User? user;            // Si está autenticado, tenemos datos
  final String? errorMessage;  // Si falló, tenemos mensaje
  final bool isLoading;        // Para mostrar spinners en el botón

  const AuthState({
    this.status = AuthStatus.checking,
    this.user,
    this.errorMessage,
    this.isLoading = false,
  });

  // copyWith: Para crear nuevos estados basados en el anterior
  AuthState copyWith({
    AuthStatus? status,
    User? user,
    String? errorMessage,
    bool? isLoading,
  }) {
    return AuthState(
      status: status ?? this.status,
      user: user ?? this.user,
      errorMessage: errorMessage, // Si no se pasa, se asume null (limpiar error)
      isLoading: isLoading ?? this.isLoading,
    );
  }

  @override
  List<Object?> get props => [status, user, errorMessage, isLoading];
}
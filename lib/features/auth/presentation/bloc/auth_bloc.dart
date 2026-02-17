import 'package:controlhh/features/auth/data/repositories/auth_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

// Importamos Dominio y Core
import '../../../../core/usecases/usecase.dart'; // Para NoParams
import '../../domain/entities/user.dart';
import '../../domain/usecases/login_user.dart';
import '../../domain/usecases/check_auth_status.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  // Inyectamos los Casos de Uso (No los repositorios directamente, si queremos ser puristas)
  final LoginUser loginUser;
  final CheckAuthStatus checkAuthStatus;
  final AuthRepository authRepository; // Para logout rápido

  AuthBloc({
    required this.loginUser,
    required this.checkAuthStatus,
    required this.authRepository,
  }) : super(const AuthState()) {
    
    // Registramos los manejadores de eventos
    on<AuthLoginUser>(_onLoginUser);
    on<AuthCheckStatus>(_onCheckStatus);
    on<AuthLogout>(_onLogout);
  }

  // MANEJADOR 1: Login
  Future<void> _onLoginUser(AuthLoginUser event, Emitter<AuthState> emit) async {
    // 1. Emitimos estado de carga (Spinner girando)
    emit(state.copyWith(isLoading: true, errorMessage: null));

    // 2. Llamamos al UseCase
    final result = await loginUser(LoginParams(
      username: event.email, 
      password: event.password
    ));

    // 3. Manejamos el resultado (Either) con fold
    result.fold(
      (failure) {
        // Lado Izquierdo: Error
        emit(state.copyWith(
          isLoading: false,
          errorMessage: failure.message,
          status: AuthStatus.notAuthenticated,
        ));
      },
      (user) {
        // Lado Derecho: Éxito
        emit(state.copyWith(
          isLoading: false,
          status: AuthStatus.authenticated,
          user: user,
          errorMessage: null,
        ));
      },
    );
  }

  // MANEJADOR 2: Verificar Estado (Splash)
  Future<void> _onCheckStatus(AuthCheckStatus event, Emitter<AuthState> emit) async {
    final result = await checkAuthStatus(const NoParams());

    result.fold(
      (failure) => emit(state.copyWith(status: AuthStatus.notAuthenticated)),
      (user) => emit(state.copyWith(status: AuthStatus.authenticated, user: user)),
    );
  }

  // MANEJADOR 3: Logout
  Future<void> _onLogout(AuthLogout event, Emitter<AuthState> emit) async {
    await authRepository.logout(); // Asumimos que logout no falla
    emit(state.copyWith(status: AuthStatus.notAuthenticated, user: null));
  }
}
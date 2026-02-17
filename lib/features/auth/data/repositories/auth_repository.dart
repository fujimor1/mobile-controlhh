import 'package:controlhh/features/auth/domain/entities/user.dart';
import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';

abstract class AuthRepository {
  // 1. Iniciar Sesión
  // Retorna: O un fallo (Izquierda) o un Usuario (Derecha)
  Future<Either<Failure, User>> login(String username, String password);

  // 2. Registrarse (Opcional por ahora, pero bueno tenerlo en el contrato)
  Future<Either<Failure, User>> register(String email, String password, String fullName);

  // 3. Verificar si el usuario ya está logueado al abrir la app
  // Útil para el Splash Screen
  Future<Either<Failure, User>> checkAuthStatus();

  // 4. Cerrar Sesión
  // Generalmente no falla, así que puede ser void o Future<void>
  Future<void> logout();
}
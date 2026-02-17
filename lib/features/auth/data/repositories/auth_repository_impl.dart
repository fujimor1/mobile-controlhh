import 'package:controlhh/core/utils/token_storage.dart';
import 'package:controlhh/features/auth/data/datasource/auth_remote_datasource.dart';
import 'package:controlhh/features/auth/data/repositories/auth_repository.dart';
import 'package:dartz/dartz.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/user.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, User>> login(String username, String password) async {
    try {
      final userModel = await remoteDataSource.login(username, password);
      
      // --- NUEVO: GUARDAMOS EL TOKEN AL RECIBIRLO ---
      TokenStorage().saveToken(userModel.token);
      print('💾 Token guardado en memoria: ${userModel.token}');

      return Right(userModel);
    } on ServerException catch (e) {
      // Fallo conocido: Retornamos lado Izquierdo (Left) con mensaje del server
      return Left(ServerFailure(e.message));
    } catch (e) {
      // Fallo desconocido
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, User>> checkAuthStatus() async {
    try {
      // Aquí normalmente leerías el token guardado localmente (KeyValueStorage)
      // Como aún no implementamos LocalStorage, simularemos que falló o pediremos al remote.
      // Por ahora, dejémoslo pendiente o simulado.
      return const Left(CacheFailure('Token no encontrado')); 
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  // Implementar logout y register si los definiste en la interfaz...
  @override
  Future<void> logout() async {
    // Borrar token local
  }
  
  @override
  Future<Either<Failure, User>> register(String email, String password, String fullName) async {
     // Lógica similar al login...
     throw UnimplementedError();
  }
}
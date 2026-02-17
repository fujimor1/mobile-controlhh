import 'package:controlhh/core/networks/dio_client.dart';
import 'package:dio/dio.dart';
import '../../../../core/constants/api_constants.dart';
import '../../../../core/errors/exceptions.dart';
import '../models/user_model.dart';

// 1. El Contrato (Interface)
// Define qué operaciones de red necesitamos
abstract class AuthRemoteDataSource {
  Future<UserModel> login(String username, String password);
  Future<UserModel> checkAuthStatus(String token);
}

// 2. La Implementación
// Aquí usamos DioClient para hablar con Django
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final DioClient dioClient;

  AuthRemoteDataSourceImpl({required this.dioClient});

  @override
  Future<UserModel> login(String username, String password) async {
    try {
      // Tu endpoint parece ser /auth/token/
      final response = await dioClient.post(
        '/auth/token/', // Asegúrate de que coincida con tu ApiConstants
        data: {'username': username, 'password': password},
      );

      if (response.statusCode == 200) {
        final data = response.data;

        // --- CORRECCIÓN AQUÍ ---
        // Tu backend devuelve: { "access": "...", "refresh": "..." }
        // No devuelve datos del usuario, así que los simulamos o decodificamos luego.

        return UserModel.fromJson({
          'username':
              username, // Usamos el que enviamos, ya que el back no lo devuelve
          'token':
              data['access'], // <--- ¡OJO! Aquí cambiamos 'token' por 'access'
          'is_staff':
              false, // Default, ya que el JWT login por defecto no trae esto
          'is_superuser': false, // Default
          // Si tu UserModel tiene campo refresh, agrégalo: 'refresh': data['refresh']
        });
      } else {
        throw ServerException('Error al iniciar sesión');
      }
    } on DioException catch (e) {
      // ... (Mismo manejo de error que tenías)
      throw ServerException(e.message ?? 'Error de conexión');
    } catch (e) {
      throw ServerException('Error inesperado: $e');
    }
  }

  @override
  Future<UserModel> checkAuthStatus(String token) async {
    try {
      // Petición para verificar si el token sigue vivo
      final response = await dioClient.get(
        ApiConstants.refreshToken, // O el endpoint '/users/me/'
        // Aquí DioClient debería inyectar el token en el Header,
        // o lo pasamos manual options: Options(headers: {'Authorization': 'Token $token'})
      );

      if (response.statusCode == 200) {
        final data = response.data;
        // Reconstruimos el usuario
        return UserModel.fromJson(data);
      } else {
        throw ServerException('Token inválido o expirado');
      }
    } catch (e) {
      throw ServerException('Sesión caducada');
    }
  }
}

import 'package:dio/dio.dart';
import '../constants/api_constants.dart';
import '../utils/token_storage.dart'; // <--- Importamos el Storage

class DioClient {
  final Dio _dio;

  DioClient()
      : _dio = Dio(
          BaseOptions(
            baseUrl: ApiConstants.baseUrl,
            connectTimeout: const Duration(seconds: 10),
            receiveTimeout: const Duration(seconds: 10),
            headers: {
              'Content-Type': 'application/json',
              'Accept': 'application/json',
            },
          ),
        ) {
    
    // --- AQUÍ ESTÁ LA MAGIA DEL INTERCEPTOR ---
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          
          // 1. Obtenemos el token de la memoria
          final token = TokenStorage().getToken();
          
          // 2. Si existe, lo inyectamos en el Header
          if (token != null && token.isNotEmpty) {
            // NOTA: Django suele usar 'Token <hash>', JWT usa 'Bearer <hash>'
            // Si te sigue dando 401, prueba cambiando 'Token' por 'Bearer'
            options.headers['Authorization'] = 'Bearer $token'; 
          }
          
          print('🌐 REQUEST [${options.method}] => PATH: ${options.path}');
          print('🔑 HEADERS: ${options.headers}'); // Para depurar
          return handler.next(options);
        },
        onResponse: (response, handler) {
          print('✅ RESPONSE [${response.statusCode}] => DATA: ${response.data}');
          return handler.next(response);
        },
        onError: (DioException e, handler) {
          print('❌ ERROR [${e.response?.statusCode}] => MENSAJE: ${e.message}');
          return handler.next(e);
        },
      ),
    );
  }

  // --- MÉTODOS HTTP ---
  // Actualizamos para permitir enviar 'Options' personalizados si fuera necesario

  Future<Response> get(String path, {Map<String, dynamic>? queryParameters, Options? options}) async {
    try {
      return await _dio.get(path, queryParameters: queryParameters, options: options);
    } catch (e) {
      rethrow;
    }
  }

  Future<Response> post(String path, {dynamic data, Options? options}) async {
    try {
      return await _dio.post(path, data: data, options: options);
    } catch (e) {
      rethrow;
    }
  }
  
  Future<Response> put(String path, {dynamic data, Options? options}) async {
    try {
      return await _dio.put(path, data: data, options: options);
    } catch (e) {
      rethrow;
    }
  }

  Future<Response> patch(String path, {dynamic data, Options? options}) async {
    try {
      return await _dio.patch(path, data: data, options: options);
    } catch (e) {
      rethrow;
    }
  }

  Future<Response> delete(String path, {dynamic data, Options? options}) async {
    try {
      return await _dio.delete(path, data: data, options: options);
    } catch (e) {
      rethrow;
    }
  }

}
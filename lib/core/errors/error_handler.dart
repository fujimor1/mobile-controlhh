import 'package:dio/dio.dart';
import 'exceptions.dart'; // Importa tus excepciones personalizadas

class ErrorHandler {
  static Exception handle(dynamic error) {
    if (error is DioException) {
      switch (error.type) {
        case DioExceptionType.connectionTimeout:
        case DioExceptionType.sendTimeout:
        case DioExceptionType.receiveTimeout:
          return ServerException("Tiempo de espera agotado. Revisa tu conexión.");
          
        case DioExceptionType.badResponse:
          // Aquí capturamos el mensaje que manda el Backend (Django)
          // Ej: { "detail": "Credenciales inválidas" }
          final message = error.response?.data['detail'] ?? 
                          error.response?.data['message'] ?? 
                          "Error en el servidor (${error.response?.statusCode})";
          return ServerException(message);
          
        case DioExceptionType.connectionError:
          return ServerException("No hay conexión a internet.");
          
        default:
          return ServerException("Ocurrió un error inesperado de red.");
      }
    } else {
      return ServerException("Error desconocido: $error");
    }
  }
}
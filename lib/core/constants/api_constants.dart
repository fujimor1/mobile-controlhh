class ApiConstants {
  // 1. Base URL (Cambia esto por tu IP local o servidor real)
  // Para Android Emulator usa: 'http://10.0.2.2:8000/api'
  // Para iOS Simulator usa: 'http://127.0.0.1:8000/api'
  // Para Celular Físico: Usa tu IP de red local 'http://192.168.1.X:8000/api'
  static const String baseUrl = 'http://10.0.2.2:8000/api/v1';

  // 2. Endpoints de Auth
  static const String login = '/auth/token/';
  static const String register = '/auth/register/';
  static const String refreshToken = '/auth/refresh/';
  
  // 3. Endpoints de Catálogo
  static const String products = '/productos/';
  
  // 4. Endpoints de Pedidos
  static const String orders = '/orders/';
}
class TokenStorage {
  // Patrón Singleton: Una única instancia para toda la app
  static final TokenStorage _instance = TokenStorage._internal();
  
  factory TokenStorage() {
    return _instance;
  }
  
  TokenStorage._internal();

  String? _token;

  // Guardar token
  void saveToken(String token) {
    _token = token;
  }

  // Leer token
  String? getToken() {
    return _token;
  }

  // Borrar token (Logout)
  void clearToken() {
    _token = null;
  }
}
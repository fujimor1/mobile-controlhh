import 'package:equatable/equatable.dart';

class User extends Equatable {
  final String username; // Lo usas para mostrar "Hola, Admin"
  final String token;    // La llave para hacer peticiones
  final bool isAdmin;    // Necesario para saber si mostrar el Dashboard
  final bool isStaff;    // Necesario para saber si es operario de planta

  const User({
    required this.username,
    required this.token,
    this.isAdmin = false,
    this.isStaff = false,
  });

  @override
  List<Object?> get props => [username, token, isAdmin, isStaff];
}
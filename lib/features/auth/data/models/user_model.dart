import '../../domain/entities/user.dart';

class UserModel extends User {
  const UserModel({
    required super.username,
    required super.token,
    super.isAdmin,
    super.isStaff,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      username: json['username'] ?? 'Usuario', // Si no viene, ponemos default
      token: json['token'] ?? '', // Esto SIEMPRE debe venir
      
      // Mapeamos los permisos de Django
      // is_superuser = Admin total
      isAdmin: json['is_superuser'] ?? false, 
      
      // is_staff = Acceso al admin panel (o operario en tu caso)
      isStaff: json['is_staff'] ?? false, 
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'username': username,
      'token': token,
      'is_superuser': isAdmin,
      'is_staff': isStaff,
    };
  }
}
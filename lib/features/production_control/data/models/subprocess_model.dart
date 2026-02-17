import '../../domain/entities/subprocess.dart';

class SubprocessModel extends Subprocess {
  SubprocessModel({
    required super.id,
    required super.name,
    required super.sequenceOrder,
  });

  factory SubprocessModel.fromJson(Map<String, dynamic> json) {
    return SubprocessModel(
      id: json['id'],
      name: json['nombre'],
      sequenceOrder: json['orden_secuencia'] ?? 0,
    );
  }
}
import '../../domain/entities/process.dart';
import 'subprocess_model.dart'; // Importamos el modelo, no la entidad, para usar el fromJson

class ProcessModel extends Process {
  ProcessModel({
    required super.id,
    required super.name,
    required super.sequenceOrder,
    required super.subprocesses,
  });

  factory ProcessModel.fromJson(Map<String, dynamic> json) {
    return ProcessModel(
      id: json['id'],
      name: json['nombre'],
      sequenceOrder: json['orden_secuencia'] ?? 0,
      // Mapeamos la lista de JSON a una lista de SubprocessModel
      subprocesses: (json['subprocesos'] as List<dynamic>?)
              ?.map((e) => SubprocessModel.fromJson(e))
              .toList() ??
          [],
    );
  }
}
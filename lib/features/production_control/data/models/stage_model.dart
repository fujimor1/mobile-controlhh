import '../../domain/entities/stage.dart';
import 'process_model.dart';

class StageModel extends Stage {
  StageModel({
    required super.id,
    required super.name,
    required super.sequenceOrder,
    required super.processes,
  });

  factory StageModel.fromJson(Map<String, dynamic> json) {
    return StageModel(
      id: json['id'],
      name: json['nombre'],
      sequenceOrder: json['orden_secuencia'] ?? 0,
      // Mapeamos la lista de JSON a una lista de ProcessModel
      processes: (json['procesos'] as List<dynamic>?)
              ?.map((e) => ProcessModel.fromJson(e))
              .toList() ??
          [],
    );
  }
}
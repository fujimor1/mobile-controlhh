import '../../domain/entities/worker.dart';

class WorkerModel extends Worker {
  const WorkerModel({
    required super.id,
    required super.nombres,
    required super.apellidos,
    super.codigo,
    required super.tipo,
  });

  // Mapeo desde el JSON del backend
  factory WorkerModel.fromJson(Map<String, dynamic> json) {
    return WorkerModel(
      id: json['id'],
      nombres: json['nombres'],
      apellidos: json['apellidos'],
      codigo: json['codigo'],
      tipo: json['tipo'],
    );
  }

  // Mapeo hacia JSON (por si necesitas enviar un objeto trabajador completo)
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nombres': nombres,
      'apellidos': apellidos,
      'codigo': codigo,
      'tipo': tipo,
    };
  }
}
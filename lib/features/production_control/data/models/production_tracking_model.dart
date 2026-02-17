import '../../domain/entities/production_tracking.dart'; // Lo crearemos en el paso 2

class ProductionTrackingModel extends ProductionTracking {
  ProductionTrackingModel({
    required super.id,
    required super.status,
    required super.subprocessName,
    required super.accumulatedSeconds,
    super.startDate,
    super.assignedWorkerIds,
  });

  factory ProductionTrackingModel.fromJson(Map<String, dynamic> json) {
  return ProductionTrackingModel(
    id: json['id'],
    status: json['estado'], // 'PENDIENTE', 'EN_PROGRESO', etc.
    
    // CORRECCIÓN 1: Acceder al nombre dentro del objeto 'subproceso_actual'
    subprocessName: json['subproceso_actual'] != null 
        ? json['subproceso_actual']['nombre'] 
        : 'Proceso Desconocido',
        
    accumulatedSeconds: json['duracion_total_segundos'] ?? 0,
    
    startDate: json['fecha_inicio'] != null 
        ? DateTime.parse(json['fecha_inicio']) 
        : null,
    
    // CORRECCIÓN 2: Mapear la lista de objetos para extraer solo el ID
    assignedWorkerIds: (json['trabajadores_asignados'] as List<dynamic>?)
        ?.map((worker) => worker['id'] as int) // Extraemos el 'id' de cada objeto
        .toList() ?? [],
  );
}
}
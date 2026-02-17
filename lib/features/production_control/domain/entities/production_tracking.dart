class ProductionTracking {
  final int id;
  final String status;            // 'PENDIENTE', 'EN_PROGRESO', 'PAUSADO', 'FINALIZADO'
  final String subprocessName;    // Ej: "Mezclado", "Etiquetado"
  final int accumulatedSeconds;   // Tiempo total acumulado (del backend)
  final DateTime? startDate;      // Fecha en que inició
  final List<int> assignedWorkerIds; // Lista de IDs de trabajadores asignados

  ProductionTracking({
    required this.id,
    required this.status,
    required this.subprocessName,
    required this.accumulatedSeconds,
    this.startDate,
    this.assignedWorkerIds = const [],
  });

  // Getter útil para la UI
  bool get isRunning => status == 'EN_PROGRESO';

  // --- EL MÉTODO COPYWITH QUE FALTABA ---
  ProductionTracking copyWith({
    int? id,
    String? status,
    String? subprocessName,
    int? accumulatedSeconds,
    DateTime? startDate,
    List<int>? assignedWorkerIds,
  }) {
    return ProductionTracking(
      id: id ?? this.id,
      status: status ?? this.status,
      subprocessName: subprocessName ?? this.subprocessName,
      accumulatedSeconds: accumulatedSeconds ?? this.accumulatedSeconds,
      startDate: startDate ?? this.startDate,
      assignedWorkerIds: assignedWorkerIds ?? this.assignedWorkerIds,
    );
  }
}
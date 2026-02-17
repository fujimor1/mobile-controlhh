part of 'production_execution_bloc.dart';

abstract class ProductionExecutionEvent {}

class LoadExecutionData extends ProductionExecutionEvent {
  // Cambiamos orderId a itemOrdenId para ser exactos con el backend (item_orden)
  final int orderId; 
  final int subprocesoId;

  // Usamos {required} para evitar errores al pasar los datos desde la Screen
  LoadExecutionData({
    required this.orderId, 
    required this.subprocesoId,
  });
}

// NUEVO: Evento para obtener los trabajadores del backend
class LoadWorkersEvent extends ProductionExecutionEvent {}

class ExecutionTimerEvent extends ProductionExecutionEvent {
  final String action;
  ExecutionTimerEvent(this.action);
}

class UpdateWorkersEvent extends ProductionExecutionEvent {
  final List<int> workerIds;
  UpdateWorkersEvent(this.workerIds);
}

class _TimerTickEvent extends ProductionExecutionEvent {
  final int duration;
  _TimerTickEvent(this.duration);
}
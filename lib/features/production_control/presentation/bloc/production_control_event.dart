part of 'production_control_bloc.dart';

sealed class ProductionControlEvent extends Equatable {
  const ProductionControlEvent();

  @override
  List<Object> get props => [];
}

// 1. Cargar la cola de trabajo (Pendientes y En Proceso)
class ProductionLoadQueue extends ProductionControlEvent {}

// 2. Iniciar Producción (Asignar Lote)
class ProductionStartOrder extends ProductionControlEvent {
  final int orderId;
  final String batchCode; // El jefe de planta debe escribir esto

  const ProductionStartOrder({
    required this.orderId,
    required this.batchCode,
  });

  @override
  List<Object> get props => [orderId, batchCode];
}

// 3. Finalizar Producción
class ProductionFinishOrder extends ProductionControlEvent {
  final int orderId;

  const ProductionFinishOrder(this.orderId);

  @override
  List<Object> get props => [orderId];
}
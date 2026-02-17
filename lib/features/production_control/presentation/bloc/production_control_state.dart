part of 'production_control_bloc.dart';

enum ProductionStatus { initial, loading, success, failure }

class ProductionControlState extends Equatable {
  final ProductionStatus status;
  final List<Order> orders;      // La cola de producción
  final String? errorMessage;
  final String? actionMessage;   // Mensaje de éxito (ej: "Lote asignado")
  final bool isLoadingAction;    // Para spinners en los botones individuales

  const ProductionControlState({
    this.status = ProductionStatus.initial,
    this.orders = const [],
    this.errorMessage,
    this.actionMessage,
    this.isLoadingAction = false,
  });

  ProductionControlState copyWith({
    ProductionStatus? status,
    List<Order>? orders,
    String? errorMessage,
    String? actionMessage,
    bool? isLoadingAction,
  }) {
    return ProductionControlState(
      status: status ?? this.status,
      orders: orders ?? this.orders,
      errorMessage: errorMessage, // Si no se pasa, se limpia (null)
      actionMessage: actionMessage, // Si no se pasa, se limpia (null)
      isLoadingAction: isLoadingAction ?? this.isLoadingAction,
    );
  }

  @override
  List<Object?> get props => [status, orders, errorMessage, actionMessage, isLoadingAction];
}
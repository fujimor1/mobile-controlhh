part of 'order_bloc.dart';

enum OrderStatus { initial, loading, success, failure }

class OrderState extends Equatable {
  final OrderStatus status;
  final List<Order> historyOrders; // Historial
  final Order? currentDraft;       // El carrito activo (puede ser null)
  final String? errorMessage;
  final bool isLoadingAction;      // Para spinners pequeños al agregar/confirmar

  const OrderState({
    this.status = OrderStatus.initial,
    this.historyOrders = const [],
    this.currentDraft,
    this.errorMessage,
    this.isLoadingAction = false,
  });

  OrderState copyWith({
    OrderStatus? status,
    List<Order>? historyOrders,
    Order? currentDraft,
    String? errorMessage,
    bool? isLoadingAction,
  }) {
    return OrderState(
      status: status ?? this.status,
      historyOrders: historyOrders ?? this.historyOrders,
      currentDraft: currentDraft ?? this.currentDraft,
      errorMessage: errorMessage,
      isLoadingAction: isLoadingAction ?? this.isLoadingAction,
    );
  }

  @override
  List<Object?> get props => [status, historyOrders, currentDraft, errorMessage, isLoadingAction];
}
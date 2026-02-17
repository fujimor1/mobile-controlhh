import 'package:controlhh/features/order/domain/usecases/delete_order_item.dart';
import 'package:controlhh/features/order/domain/usecases/update_order_item.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

// Imports de tus dominios
import '../../../../core/usecases/usecase.dart';
import '../../domain/entities/order.dart';
import '../../domain/usecases/get_orders_history.dart';
import '../../domain/usecases/get_current_draft.dart';
import '../../domain/usecases/confirm_order.dart';
import '../../domain/usecases/add_item_to_draft.dart';

part 'order_event.dart';
part 'order_state.dart';

class OrderBloc extends Bloc<OrderEvent, OrderState> {
  final GetOrdersHistory getOrdersHistory;
  final GetCurrentDraft getCurrentDraft;
  final ConfirmOrder confirmOrder;
  final AddItemToDraft addItemToDraft;
  final UpdateOrderItem updateOrderItem;
  final DeleteOrderItem deleteOrderItem;

  OrderBloc({
    required this.getOrdersHistory,
    required this.getCurrentDraft,
    required this.confirmOrder,
    required this.addItemToDraft,
    required this.updateOrderItem,
    required this.deleteOrderItem,
  }) : super(const OrderState()) {
    
    on<OrderLoadHistory>(_onLoadHistory);
    on<OrderLoadDraft>(_onLoadDraft);
    on<OrderAddItem>(_onAddItem);
    on<OrderConfirm>(_onConfirmOrder);
    on<OrderUpdateItem>(_onUpdateItem);
    on<OrderDeleteItem>(_onDeleteItem);
  }

  // 1. CARGAR HISTORIAL
  Future<void> _onLoadHistory(OrderLoadHistory event, Emitter<OrderState> emit) async {
    emit(state.copyWith(status: OrderStatus.loading));
    
    final result = await getOrdersHistory(const NoParams());

    result.fold(
      (failure) => emit(state.copyWith(
        status: OrderStatus.failure, 
        errorMessage: failure.message
      )),
      (orders) => emit(state.copyWith(
        status: OrderStatus.success, 
        historyOrders: orders
      )),
    );
  }

  // 2. CARGAR CARRITO (BORRADOR)
  Future<void> _onLoadDraft(OrderLoadDraft event, Emitter<OrderState> emit) async {
    // No ponemos loading global para no bloquear toda la pantalla si ya hay datos
    // Pero si es la primera vez, quizás sí.
    
    final result = await getCurrentDraft(const NoParams());

    result.fold(
      (failure) => emit(state.copyWith(errorMessage: failure.message)),
      (draft) => emit(state.copyWith(currentDraft: draft)), // Puede ser null y está bien
    );
  }

  // 3. AGREGAR ITEM
  Future<void> _onAddItem(OrderAddItem event, Emitter<OrderState> emit) async {
    emit(state.copyWith(isLoadingAction: true)); // Loading pequeño

    final result = await addItemToDraft(AddItemParams(
      productId: event.productId,
      quantity: event.quantity,
    ));

    result.fold(
      (failure) {
        emit(state.copyWith(
          isLoadingAction: false, 
          errorMessage: "Error al agregar: ${failure.message}"
        ));
      },
      (_) {
        emit(state.copyWith(isLoadingAction: false));
        // Éxito: Recargamos el carrito para ver el cambio reflejado
        add(OrderLoadDraft());
      },
    );
  }

  // 4. CONFIRMAR PEDIDO
  Future<void> _onConfirmOrder(OrderConfirm event, Emitter<OrderState> emit) async {
    emit(state.copyWith(isLoadingAction: true));

    final result = await confirmOrder(event.orderId);

    result.fold(
      (failure) => emit(state.copyWith(
        isLoadingAction: false, 
        errorMessage: failure.message
      )),
      (_) {
        emit(OrderState(
          status: OrderStatus.success,
          historyOrders: state.historyOrders, // Mantenemos el historial previo mientras carga el nuevo
          currentDraft: null,                 // <--- ¡FORZAMOS NULL!
          isLoadingAction: false,
        ));
        add(OrderLoadHistory()); 
      },
    );
  }

  Future<void> _onUpdateItem(OrderUpdateItem event, Emitter<OrderState> emit) async {
    // Opcional: emit(state.copyWith(isLoadingAction: true)); 
    // Para cambios pequeños como +1/-1 a veces es mejor no bloquear la UI completa
    
    final result = await updateOrderItem(UpdateItemParams(
      itemId: event.itemId, 
      quantity: event.quantity
    ));

    result.fold(
      (failure) => emit(state.copyWith(errorMessage: failure.message)),
      (_) {
        // Éxito: Recargamos el borrador para ver el precio/cantidad actualizado
        add(OrderLoadDraft());
      },
    );
  }

  Future<void> _onDeleteItem(OrderDeleteItem event, Emitter<OrderState> emit) async {
    final result = await deleteOrderItem(event.itemId);

    result.fold(
      (failure) => emit(state.copyWith(errorMessage: failure.message)),
      (_) {
        add(OrderLoadDraft());
      },
    );
  }
}
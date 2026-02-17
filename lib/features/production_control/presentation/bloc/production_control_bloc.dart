import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/usecases/usecase.dart';
import '../../../order/domain/entities/order.dart';
import '../../domain/usecases/get_production_queue.dart';
import '../../domain/usecases/start_production.dart';
import '../../domain/usecases/finish_production.dart';

part 'production_control_event.dart';
part 'production_control_state.dart';

class ProductionControlBloc extends Bloc<ProductionControlEvent, ProductionControlState> {
  final GetProductionQueue getProductionQueue;
  final StartProduction startProduction;
  final FinishProduction finishProduction;

  // --- CORRECCIÓN: Eliminado 'Object object' ---
  ProductionControlBloc({
    required this.getProductionQueue,
    required this.startProduction,
    required this.finishProduction,
  }) : super(const ProductionControlState()) {
    
    on<ProductionLoadQueue>(_onLoadQueue);
    on<ProductionStartOrder>(_onStartOrder);
    on<ProductionFinishOrder>(_onFinishOrder);
  }

  // 1. CARGAR COLA
  Future<void> _onLoadQueue(ProductionLoadQueue event, Emitter<ProductionControlState> emit) async {
    emit(state.copyWith(status: ProductionStatus.loading));

    // Aquí está perfecto, usas NoParams()
    final result = await getProductionQueue(const NoParams());

    result.fold(
      (failure) => emit(state.copyWith(
        status: ProductionStatus.failure,
        errorMessage: failure.message,
      )),
      (orders) => emit(state.copyWith(
        status: ProductionStatus.success,
        orders: orders,
      )),
    );
  }

  // 2. INICIAR PRODUCCIÓN (Asignar Lote)
  Future<void> _onStartOrder(ProductionStartOrder event, Emitter<ProductionControlState> emit) async {
    emit(state.copyWith(isLoadingAction: true));

    try {
      // 1. Buscamos la orden completa en nuestro estado actual para sacar sus ítems
      final order = state.orders.firstWhere((o) => o.id == event.orderId);
      
      // 2. Validamos que tenga ítems
      if (order.items.isEmpty) {
        emit(state.copyWith(
          isLoadingAction: false, 
          errorMessage: "La orden no tiene ítems para producir."
        ));
        return;
      }

      // 3. Tomamos el ID del PRIMER ítem
      final itemId = order.items.first.id;

      // 4. Llamamos al caso de uso con el ID DEL ÍTEM
      final result = await startProduction(StartProductionParams(
        itemId: itemId, 
        batchCode: event.batchCode,
      ));

      result.fold(
        (failure) => emit(state.copyWith(
          isLoadingAction: false,
          errorMessage: failure.message,
        )),
        (_) {
          emit(state.copyWith(
            isLoadingAction: false,
            actionMessage: "Producción iniciada para el ítem #$itemId (Lote: ${event.batchCode})",
          ));
          add(ProductionLoadQueue());
        },
      );
    } catch (e) {
      emit(state.copyWith(
        isLoadingAction: false,
        errorMessage: "Error al procesar la orden: $e"
      ));
    }
  }

  // 3. FINALIZAR PRODUCCIÓN
  Future<void> _onFinishOrder(ProductionFinishOrder event, Emitter<ProductionControlState> emit) async {
    emit(state.copyWith(isLoadingAction: true));

    final result = await finishProduction(event.orderId);

    result.fold(
      (failure) => emit(state.copyWith(
        isLoadingAction: false,
        errorMessage: failure.message,
      )),
      (_) {
        emit(state.copyWith(
          isLoadingAction: false,
          actionMessage: "Orden #${event.orderId} finalizada exitosamente.",
        ));
        add(ProductionLoadQueue());
      },
    );
  }
}
import 'dart:async';
import 'package:controlhh/core/usecases/usecase.dart';
import 'package:controlhh/features/production_control/domain/entities/production_tracking.dart';
import 'package:controlhh/features/production_control/domain/entities/worker.dart';
import 'package:controlhh/features/production_control/domain/usecases/assign_workers.dart';
import 'package:controlhh/features/production_control/domain/usecases/control_time.dart';
import 'package:controlhh/features/production_control/domain/usecases/get_tracking_by_order.dart';
import 'package:controlhh/features/production_control/domain/usecases/get_workers.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// --- Partes ---
part 'production_execution_event.dart';
part 'production_execution_state.dart';

class ProductionExecutionBloc extends Bloc<ProductionExecutionEvent, ProductionExecutionState> {
  // Inyectamos los UseCases en lugar del Repository directo
  final GetTrackingByOrder getTrackingByOrder;
  final ControlTime controlTime;
  final AssignWorkers assignWorkers;
  final GetWorkers getWorkers;
  
  Timer? _timer;

  ProductionExecutionBloc({
    required this.getTrackingByOrder,
    required this.controlTime,
    required this.assignWorkers, 
    required this.getWorkers,
  }) : super(const ProductionExecutionState()) {
    
    on<LoadExecutionData>(_onLoadData);
    on<LoadWorkersEvent>(_onLoadWorkers);
    on<ExecutionTimerEvent>(_onTimerAction);
    on<UpdateWorkersEvent>(_onUpdateWorkers);
    on<_TimerTickEvent>(_onTick);
  }

  Future<void> _onLoadWorkers(LoadWorkersEvent event, Emitter<ProductionExecutionState> emit) async {
    final result = await getWorkers(const NoParams());
    
    result.fold(
      (failure) => emit(state.copyWith(errorMessage: failure.message)),
      (workers) => emit(state.copyWith(availableWorkers: workers)),
    );
  }

  // 1. CARGAR DATOS (Al entrar a la pantalla)
  Future<void> _onLoadData(LoadExecutionData event, Emitter<ProductionExecutionState> emit) async {
    emit(state.copyWith(isLoading: true));

    // Usamos el UseCase
    final result = await getTrackingByOrder(event.orderId);

    result.fold(
      (failure) => emit(state.copyWith(
        isLoading: false, 
        errorMessage: failure.message
      )),
      (tracking) {
        emit(state.copyWith(
          isLoading: false,
          tracking: tracking,
          currentSeconds: tracking.accumulatedSeconds,
        ));
        _manageTicker(tracking);
        add(LoadWorkersEvent());
      },
    );
  }

  // 2. CONTROLAR TIEMPO (Botones Play/Pause/Stop)
  Future<void> _onTimerAction(ExecutionTimerEvent event, Emitter<ProductionExecutionState> emit) async {
    if (state.tracking == null) return;

    // Usamos el UseCase con sus Params
    final result = await controlTime(ControlTimeParams(
      trackingId: state.tracking!.id,
      event: event.action,
    ));

    result.fold(
      (failure) => emit(state.copyWith(errorMessage: failure.message)),
      (newTracking) {
        emit(state.copyWith(
          tracking: newTracking,
          currentSeconds: newTracking.accumulatedSeconds,
          successMessage: _getSuccessMessage(event.action),
        ));
        _manageTicker(newTracking);
      },
    );
  }

  // 3. ASIGNAR TRABAJADORES (Checkbox)
  Future<void> _onUpdateWorkers(UpdateWorkersEvent event, Emitter<ProductionExecutionState> emit) async {
    if (state.tracking == null) return;

    // Usamos el UseCase con sus Params
    final result = await assignWorkers(AssignWorkersParams(
      trackingId: state.tracking!.id,
      workerIds: event.workerIds,
    ));

    result.fold(
      (failure) => emit(state.copyWith(errorMessage: failure.message)),
      (_) {
        // Actualización Optimista / Local
        // (Asumiendo que tu entidad ProductionTracking tiene el método copyWith)
        final updatedTracking = state.tracking!.copyWith(
          assignedWorkerIds: event.workerIds
        );
        
        emit(state.copyWith(
          tracking: updatedTracking,
          successMessage: "Personal actualizado correctamente",
        ));
      },
    );
  }

  // 4. RELOJ INTERNO
  void _onTick(_TimerTickEvent event, Emitter<ProductionExecutionState> emit) {
    emit(state.copyWith(currentSeconds: event.duration));
  }

  // --- Helpers ---

  void _manageTicker(ProductionTracking tracking) {
    _timer?.cancel();

    if (tracking.status == 'EN_PROGRESO') {
      _timer = Timer.periodic(const Duration(seconds: 1), (_) {
        add(_TimerTickEvent(state.currentSeconds + 1));
      });
    }
  }

  String _getSuccessMessage(String action) {
    switch (action) {
      case 'INICIO': return "Producción iniciada";
      case 'PAUSA': return "Producción pausada";
      case 'REANUDAR': return "Producción reanudada";
      case 'FIN': return "Producción finalizada";
      default: return "Acción completada";
    }
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
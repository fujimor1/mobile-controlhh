import 'package:controlhh/core/errors/failures.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../domain/usecases/get_production_hierarchy_usecase.dart';
import 'production_hierarchy_event.dart';
import 'production_hierarchy_state.dart';

class ProductionHierarchyBloc extends Bloc<ProductionHierarchyEvent, ProductionHierarchyState> {
  final GetProductionHierarchyUseCase getProductionHierarchyUseCase;

  ProductionHierarchyBloc({required this.getProductionHierarchyUseCase}) 
      : super(ProductionHierarchyInitial()) {
    
    // Registramos qué hacer cuando llegue el evento LoadHierarchy
    on<LoadHierarchy>(_onLoadHierarchy);
  }

  Future<void> _onLoadHierarchy(
    LoadHierarchy event, 
    Emitter<ProductionHierarchyState> emit,
  ) async {
    // 1. Emitimos el estado de carga (para mostrar un CircularProgressIndicator)
    emit(ProductionHierarchyLoading());

    // 2. Ejecutamos el caso de uso
    final failureOrStages = await getProductionHierarchyUseCase();

    // 3. Evaluamos la respuesta usando fold (de la librería dartz)
    failureOrStages.fold(
      (failure) {
        // Si hay error, emitimos el estado de Error con el mensaje
        emit(ProductionHierarchyError(message: _mapFailureToMessage(failure)));
      },
      (stages) {
        // Si hay éxito, emitimos el estado Cargado con la lista de Etapas
        emit(ProductionHierarchyLoaded(stages: stages));
      },
    );
  }

  // Función auxiliar para extraer el mensaje de tu clase Failure
  String _mapFailureToMessage(Failure failure) {
    // Si tu ServerFailure tiene una propiedad 'message', úsala. 
    // Adapta esto según cómo tengas definida tu clase Failure.
    if (failure is ServerFailure) {
      return failure.message; 
    }
    return 'Ocurrió un error inesperado al cargar la jerarquía.';
  }
}
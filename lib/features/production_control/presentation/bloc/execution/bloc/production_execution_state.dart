part of 'production_execution_bloc.dart';

class ProductionExecutionState {
  final bool isLoading;
  final ProductionTracking? tracking;
  final List<Worker> availableWorkers; // Lista de trabajadores del back
  final int currentSeconds;
  final String? errorMessage;
  final String? successMessage;

  const ProductionExecutionState({
    this.isLoading = false,
    this.tracking,
    this.availableWorkers = const [],
    this.currentSeconds = 0,
    this.errorMessage,
    this.successMessage,
  });

  ProductionExecutionState copyWith({
    bool? isLoading,
    ProductionTracking? tracking,
    List<Worker>? availableWorkers,
    int? currentSeconds,
    String? errorMessage,
    String? successMessage,
  }) {
    return ProductionExecutionState(
      isLoading: isLoading ?? this.isLoading,
      tracking: tracking ?? this.tracking,
      availableWorkers: availableWorkers ?? this.availableWorkers,
      currentSeconds: currentSeconds ?? this.currentSeconds,
      errorMessage: errorMessage,
      successMessage: successMessage,
    );
  }
}
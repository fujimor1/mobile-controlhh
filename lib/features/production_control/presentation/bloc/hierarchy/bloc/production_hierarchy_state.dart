import 'package:equatable/equatable.dart';
import '../../../../domain/entities/stage.dart';

abstract class ProductionHierarchyState extends Equatable {
  const ProductionHierarchyState();
  
  @override
  List<Object> get props => [];
}

class ProductionHierarchyInitial extends ProductionHierarchyState {}

class ProductionHierarchyLoading extends ProductionHierarchyState {}

class ProductionHierarchyLoaded extends ProductionHierarchyState {
  final List<Stage> stages;

  const ProductionHierarchyLoaded({required this.stages});

  @override
  List<Object> get props => [stages];
}

class ProductionHierarchyError extends ProductionHierarchyState {
  final String message;

  const ProductionHierarchyError({required this.message});

  @override
  List<Object> get props => [message];
}
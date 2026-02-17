import 'package:equatable/equatable.dart';

abstract class ProductionHierarchyEvent extends Equatable {
  const ProductionHierarchyEvent();

  @override
  List<Object> get props => [];
}

class LoadHierarchy extends ProductionHierarchyEvent {
  final int orderId; // Agregamos el ID

  const LoadHierarchy(this.orderId);

  @override
  List<Object> get props => [orderId];
}
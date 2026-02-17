import 'package:flutter/material.dart';
import '../views/production_stage_selection_view.dart';

class ProductionStageSelectionScreen extends StatelessWidget {
  static const String name = 'production_stage_selection_screen';
  
  // Recibimos el ID del producto seleccionado
  final int orderId; 

  const ProductionStageSelectionScreen({
    super.key, 
    required this.orderId,
  });

  @override
  Widget build(BuildContext context) {
    // Solo instanciamos la View pasándole el dato
    return ProductionStageSelectionView(orderId: orderId);
  }
}
import 'package:equatable/equatable.dart';

// --- 1. ITEM DE LA ORDEN (ItemOrden) ---
class OrderItem extends Equatable {
  final int id;
  final int productId; // FK: producto
  final int quantity;  // cantidad
  
  // Opcionales: Solo para mostrar en la UI si el serializer trae el nombre.
  // En tu DB esto es una relación, pero en la App necesitamos mostrar texto.
  final String? productName; 
  final String? productCode;

  const OrderItem({
    required this.id,
    required this.productId,
    required this.quantity,
    this.productName,
    this.productCode,
  });

  @override
  List<Object?> get props => [id, productId, quantity, productName, productCode];
}
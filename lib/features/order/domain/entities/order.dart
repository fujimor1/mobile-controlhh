import 'package:controlhh/features/order/domain/entities/order_item.dart';
import 'package:equatable/equatable.dart';

class Order extends Equatable {
  final int id;                    // ID interno de Django
  final String orderCode;          // codigo_orden
  final String status;             // estado (CARRITO, PROCESADA...)
  final DateTime createdAt;        // fecha_creacion
  final String? assignedBatch;     // lote_asignado (Puede ser null/blank)
  final List<OrderItem> items;     // Relación inversa 'items'

  const Order({
    required this.id,
    required this.orderCode,
    required this.status,
    required this.createdAt,
    this.assignedBatch,
    required this.items,
  });

  @override
  List<Object?> get props => [id, orderCode, status, createdAt, assignedBatch, items];
}
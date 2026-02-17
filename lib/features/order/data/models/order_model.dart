import 'package:controlhh/features/order/data/models/order_item_model.dart';
import 'package:controlhh/features/order/domain/entities/order.dart';

class OrderModel extends Order {
  const OrderModel({
    required super.id,
    required super.orderCode,
    required super.status,
    required super.createdAt,
    super.assignedBatch,
    required super.items,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: json['id'] ?? 0,
      
      // Mapeo EXACTO a tus campos de Django:
      orderCode: json['codigo_orden'] ?? 'SIN-CODIGO', // codigo_orden
      status: json['estado'] ?? 'CARRITO',             // estado
      createdAt: DateTime.tryParse(json['fecha_creacion'] ?? '') ?? DateTime.now(), // fecha_creacion
      assignedBatch: json['lote_asignado'],            // lote_asignado
      
      // Lista de items
      items: (json['items'] as List<dynamic>?)
              ?.map((i) => OrderItemModel.fromJson(i))
              .toList() ?? [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'codigo_orden': orderCode,
      'estado': status,
      'fecha_creacion': createdAt.toIso8601String(),
      'lote_asignado': assignedBatch,
      'items': items.map((item) => (item as OrderItemModel).toJson()).toList(),
    };
  }
}
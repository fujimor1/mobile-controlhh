import 'package:controlhh/features/order/domain/entities/order_item.dart';

// --- MODELO DEL ITEM ---
class OrderItemModel extends OrderItem {
  const OrderItemModel({
    required super.id,
    required super.productId,
    required super.quantity,
    super.productName,
    super.productCode,
  });

  factory OrderItemModel.fromJson(Map<String, dynamic> json) {
    // Lógica para manejar si 'producto' viene como ID (int) o como Objeto
    int prodId = 0;
    String? prodName;
    String? prodCode;

    if (json['producto'] is int) {
      prodId = json['producto'];
    } else if (json['producto'] is Map) {
      // Si tu serializer tiene depth=1 o es anidado
      prodId = json['producto']['id'] ?? 0;
      prodName = json['producto']['nombre'];
      prodCode = json['producto']['codigo'];
    }

    return OrderItemModel(
      id: json['id'] ?? 0,
      productId: prodId,
      quantity: json['cantidad'] ?? 1, // Tu campo 'cantidad'
      productName: prodName,           // Datos extra para la UI
      productCode: prodCode,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'producto': productId, // Enviamos solo el ID al guardar
      'cantidad': quantity,
    };
  }
}
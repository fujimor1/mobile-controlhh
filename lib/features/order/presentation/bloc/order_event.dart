part of 'order_bloc.dart';

sealed class OrderEvent extends Equatable {
  const OrderEvent();

  @override
  List<Object> get props => [];
}

// Cargar historial de pedidos (Procesados, Completados)
class OrderLoadHistory extends OrderEvent {}

// Cargar el carrito actual (Borrador)
class OrderLoadDraft extends OrderEvent {}

// Agregar ítem al carrito
class OrderAddItem extends OrderEvent {
  final int productId;
  final int quantity;

  const OrderAddItem({required this.productId, required this.quantity});
}

// Confirmar pedido (Pasar de Carrito a Procesada)
class OrderConfirm extends OrderEvent {
  final int orderId;
  const OrderConfirm(this.orderId);
}

class OrderUpdateItem extends OrderEvent {
  final int itemId;
  final int quantity;
  const OrderUpdateItem({required this.itemId, required this.quantity});
}

class OrderDeleteItem extends OrderEvent {
  final int itemId;
  const OrderDeleteItem(this.itemId);
}
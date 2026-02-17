import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../domain/entities/order.dart';
import '../bloc/order_bloc.dart';

class OrderListView extends StatelessWidget {
  const OrderListView({super.key});

  @override
  Widget build(BuildContext context) {

    return BlocBuilder<OrderBloc, OrderState>(
      builder: (context, state) {
        // 1. Cargando
        if (state.status == OrderStatus.loading) {
          return const Center(child: CircularProgressIndicator());
        }

        // 2. Error
        if (state.status == OrderStatus.failure) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.error_outline, color: Colors.red, size: 48),
                const SizedBox(height: 16),
                Text('Error: ${state.errorMessage}'),
                TextButton(
                  onPressed: () {
                    // Aquí sí es válido llamar al evento manualmente (Botón Reintentar)
                    context.read<OrderBloc>().add(OrderLoadHistory());
                  },
                  child: const Text('Reintentar'),
                )
              ],
            ),
          );
        }

        // 3. Lista Vacía
        if (state.historyOrders.isEmpty) {
          return const Center(
            child: Text('No has realizado ninguna solicitud aún.'),
          );
        }

        // 4. Lista de Pedidos
        return RefreshIndicator(
          onRefresh: () async {
            // Permite al usuario recargar jalando la lista hacia abajo
            context.read<OrderBloc>().add(OrderLoadHistory());
          },
          child: ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: state.historyOrders.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final order = state.historyOrders[index];
              return _OrderHistoryCard(order: order);
            },
          ),
        );
      },
    );
  }
}

class _OrderHistoryCard extends StatelessWidget {
  final Order order;

  const _OrderHistoryCard({required this.order});

  @override
  Widget build(BuildContext context) {
    final dateFormatted = DateFormat('dd/MM/yyyy HH:mm').format(order.createdAt);
    
    // Configuración de colores según estado
    Color statusColor = Colors.grey;
    IconData statusIcon = Icons.access_time;

    switch (order.status) {
      case 'PROCESADA':
        statusColor = Colors.blue;
        statusIcon = Icons.settings;
        break;
      case 'EN_PRODUCCION':
        statusColor = Colors.orange;
        statusIcon = Icons.factory;
        break;
      case 'COMPLETADA':
        statusColor = Colors.green;
        statusIcon = Icons.check_circle;
        break;
    }

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () {
          // Navegar al detalle (Asegúrate de tener esta ruta en tu router)
          context.push('/orders/tracking/${order.id}');
        },
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    order.orderCode,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: statusColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        Icon(statusIcon, size: 14, color: statusColor),
                        const SizedBox(width: 4),
                        Text(
                          order.status,
                          style: TextStyle(
                            color: statusColor,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                dateFormatted,
                style: TextStyle(color: Colors.grey[600], fontSize: 13),
              ),
              const Divider(height: 20),
              Row(
                children: [
                  const Icon(Icons.list_alt, size: 16, color: Colors.grey),
                  const SizedBox(width: 4),
                  Text('${order.items.length} ítems'),
                  const Spacer(),
                  if (order.assignedBatch != null)
                    Text(
                      'Lote: ${order.assignedBatch}',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
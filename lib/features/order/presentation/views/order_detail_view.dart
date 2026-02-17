import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../config/theme/app_colors.dart';
import '../../domain/entities/order.dart';
import '../bloc/order_bloc.dart';

class OrderDetailView extends StatelessWidget {
  final String orderId;

  const OrderDetailView({super.key, required this.orderId});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OrderBloc, OrderState>(
      builder: (context, state) {
        // 1. Parsear ID
        final idParsed = int.tryParse(orderId);
        
        // 2. Buscar en la lista en memoria
        Order? order;
        try {
          order = state.historyOrders.firstWhere((o) => o.id == idParsed);
        } catch (_) {
          order = null;
        }

        if (order == null) {
          return const Center(child: Text('Orden no encontrada en el historial.'));
        }

        // 3. Renderizar Detalle
        return Column(
          children: [
            // Cabecera
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              color: Colors.white,
              child: Column(
                children: [
                  Icon(Icons.inventory_2_outlined, size: 56, color: AppColors.primary),
                  const SizedBox(height: 12),
                  Text(
                    order.orderCode,
                    style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      order.status,
                      style: TextStyle(
                        color: AppColors.primary, 
                        fontWeight: FontWeight.bold
                      ),
                    ),
                  ),
                ],
              ),
            ),
            
            const Divider(height: 1),

            // Información de Lote (Si existe)
            if (order.assignedBatch != null)
              ListTile(
                leading: const Icon(Icons.qr_code_2),
                title: const Text('Lote Asignado'),
                subtitle: Text(
                  order.assignedBatch!, 
                  style: const TextStyle(fontWeight: FontWeight.bold)
                ),
                tileColor: Colors.grey[50],
              ),

            // Título de lista
            const Padding(
              padding: EdgeInsets.fromLTRB(16, 24, 16, 8),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Detalle de la Solicitud', 
                  style: TextStyle(
                    fontWeight: FontWeight.bold, 
                    fontSize: 16, 
                    color: Colors.grey
                  )
                ),
              ),
            ),

            // Lista de Items
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: order.items.length,
                separatorBuilder: (_, __) => const Divider(),
                itemBuilder: (context, index) {
                  if( order == null ){
                    return const SizedBox();
                  }
                  final item = order.items[index];
                  return ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: Colors.grey[100],
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(Icons.shopping_bag_outlined, color: Colors.grey),
                    ),
                    title: Text(
                      item.productName ?? 'Producto #${item.productId}',
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text(item.productCode ?? 'S/C'),
                    trailing: Text(
                      'x${item.quantity}',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold, 
                        fontSize: 18
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }
}
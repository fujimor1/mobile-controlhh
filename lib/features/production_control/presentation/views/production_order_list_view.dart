import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../config/theme/app_colors.dart'; // Asegúrate de que esta ruta sea correcta
import '../../../order/domain/entities/order.dart';
import '../bloc/production_control_bloc.dart';

class ProductionOrderListView extends StatelessWidget {
  const ProductionOrderListView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tablero de Planta'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              // Recargar la lista manualmente
              context.read<ProductionControlBloc>().add(ProductionLoadQueue());
            },
          ),
        ],
      ),
      body: BlocConsumer<ProductionControlBloc, ProductionControlState>(
        listener: (context, state) {
          // 1. Manejo de Errores
          if (state.errorMessage != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.errorMessage!),
                backgroundColor: Colors.red,
                // behavior: SnackBarBehavior.floating,
              ),
            );
          }
          // 2. Manejo de Éxito (Feedback visual)
          if (state.actionMessage != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.actionMessage!),
                backgroundColor: Colors.green,
                // behavior: SnackBarBehavior.floating,
              ),
            );
          }
        },
        builder: (context, state) {
          // A) Cargando inicial
          if (state.status == ProductionStatus.loading && state.orders.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          // B) Lista Vacía
          if (state.orders.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.precision_manufacturing_outlined, size: 80, color: Colors.grey[300]),
                  const SizedBox(height: 16),
                  Text(
                    'No hay órdenes pendientes en planta',
                    style: TextStyle(fontSize: 18, color: Colors.grey[600]),
                  ),
                ],
              ),
            );
          }

          // C) Lista de Órdenes
          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: state.orders.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final order = state.orders[index];
              return _ProductionOrderCard(order: order);
            },
          );
        },
      ),
    );
  }
}

// --- WIDGET DE LA TARJETA ---

class _ProductionOrderCard extends StatelessWidget {
  final Order order;

  const _ProductionOrderCard({required this.order});

  @override
  Widget build(BuildContext context) {
    // Determinamos en qué etapa está la orden
    final isPending = order.status == 'PROCESADA';
    final isInProgress = order.status == 'EN_PRODUCCION';

    return Card(
      elevation: 3,
      shadowColor: Colors.black12,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        // Borde naranja brillante si se está trabajando en ella para destacar visualmente
        side: isInProgress 
            ? const BorderSide(color: Colors.orange, width: 2) 
            : BorderSide.none,
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Header: Código y Estado
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      order.orderCode,
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                    ),
                    // Text(
                    //   'Cliente: ${order.username}', 
                    //   style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                    // ),
                  ],
                ),
                _StatusChip(status: order.status),
              ],
            ),
            const Divider(height: 24),

            // 2. Información del Lote y Productos
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _InfoRow(
                        icon: Icons.qr_code_2, 
                        label: 'Lote:', 
                        value: order.assignedBatch ?? 'Sin asignar'
                      ),
                      const SizedBox(height: 4),
                      _InfoRow(
                        icon: Icons.inventory_2_outlined, 
                        label: 'Ítems:', 
                        value: '${order.items.length}'
                      ),
                    ],
                  ),
                ),
                // Aquí podrías poner una miniatura del producto si la tienes
              ],
            ),

            const SizedBox(height: 20),

            // 3. Botones de Acción (Dependen del estado)
            if (isPending)
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: () => _showStartProductionDialog(context, order),
                  icon: const Icon(Icons.play_arrow_rounded),
                  label: const Text('ASIGNAR LOTE E INICIAR'),
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
              ),

            if (isInProgress)
              Row(
                children: [
                  // Botón para ir a detalles (Cronómetros, etc.)
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {
                        context.pushNamed(
                          'production_stage_selection_screen', 
                          pathParameters: {'orderId': order.id.toString()}
                        );
                        // context.pushNamed('timer_control_screen', pathParameters: {'orderId': order.id.toString()});
                      },
                      icon: const Icon(Icons.timer_outlined),
                      label: const Text('GESTIONAR'),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  // Botón para Finalizar
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: () {
                        // Confirmación antes de finalizar
                        _showFinishConfirmation(context, order);
                      },
                      icon: const Icon(Icons.check_circle_outline),
                      label: const Text('FINALIZAR'),
                      style: FilledButton.styleFrom(
                        backgroundColor: Colors.green,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }

  // --- DIÁLOGOS DE ACCIÓN ---

  void _showStartProductionDialog(BuildContext context, Order order) {
    // Usamos el lote que viene del backend como sugerencia inicial
    final controller = TextEditingController(text: order.assignedBatch ?? '');
    
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Iniciar Producción'),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Orden: ${order.orderCode}', 
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)
            ),
            const SizedBox(height: 8),
            Text(
              'El sistema asignará automáticamente el primer proceso (Fabricación). Por favor, confirme el código de lote.',
              style: TextStyle(color: Colors.grey[700], fontSize: 13),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: controller,
              autofocus: order.assignedBatch == null, // Solo enfoca si está vacío
              textCapitalization: TextCapitalization.characters,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Código de Lote',
                prefixIcon: Icon(Icons.qr_code),
                helperText: 'Identificador único para trazabilidad',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () {
              if (controller.text.trim().isNotEmpty) {
                // Disparar Evento al Bloc
                // NOTA: Ya no enviamos subProcessId, el backend lo decide.
                context.read<ProductionControlBloc>().add(
                  ProductionStartOrder(
                    orderId: order.id, 
                    batchCode: controller.text.trim()
                  )
                );
                Navigator.pop(dialogContext); // Cerrar Dialog
              }
            },
            child: const Text('CONFIRMAR E INICIAR'),
          ),
        ],
      ),
    );
  }

  void _showFinishConfirmation(BuildContext context, Order order) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('¿Finalizar Producción?'),
        content: const Text('Esto marcará la orden como COMPLETADA y cerrará todos los procesos activos. ¿Estás seguro?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Colors.green),
            onPressed: () {
              context.read<ProductionControlBloc>().add(ProductionFinishOrder(order.id));
              Navigator.pop(dialogContext);
            },
            child: const Text('SÍ, FINALIZAR'),
          ),
        ],
      ),
    );
  }
}

// --- WIDGETS AUXILIARES ---

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoRow({required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 16, color: Colors.grey[600]),
        const SizedBox(width: 6),
        Text('$label ', style: TextStyle(color: Colors.grey[600], fontWeight: FontWeight.w500)),
        Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
      ],
    );
  }
}

class _StatusChip extends StatelessWidget {
  final String status;
  const _StatusChip({required this.status});

  @override
  Widget build(BuildContext context) {
    Color bg;
    Color text;
    String label;

    switch (status) {
      case 'PROCESADA':
        bg = Colors.blue.shade50;
        text = Colors.blue.shade800;
        label = "PENDIENTE";
        break;
      case 'EN_PRODUCCION':
        bg = Colors.orange.shade50;
        text = Colors.orange.shade800;
        label = "EN PLANTA";
        break;
      case 'COMPLETADA':
        bg = Colors.green.shade50;
        text = Colors.green.shade800;
        label = "TERMINADO";
        break;
      default:
        bg = Colors.grey.shade100;
        text = Colors.grey;
        label = status;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: text.withOpacity(0.3)),
      ),
      child: Text(
        label,
        style: TextStyle(color: text, fontWeight: FontWeight.bold, fontSize: 11),
      ),
    );
  }
}
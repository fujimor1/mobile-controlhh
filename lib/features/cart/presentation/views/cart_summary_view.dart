import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../config/theme/app_colors.dart';
import '../../../../features/order/presentation/bloc/order_bloc.dart';

class CartSummaryView extends StatelessWidget {
  const CartSummaryView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Confirmar Pedido')),
      body: BlocConsumer<OrderBloc, OrderState>(
        listener: (context, state) {
          if (state.errorMessage != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.errorMessage!),
                backgroundColor: Colors.red,
              ),
            );
          }

          if (state.currentDraft == null &&
              state.status == OrderStatus.success &&
              !state.isLoadingAction) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('¡Pedido enviado exitosamente!'),
                backgroundColor: Colors.green,
              ),
            );
            context.go('/');
          }
        },
        builder: (context, state) {
          final draft = state.currentDraft;

          if (draft == null) {
            return const Center(
              child: Text('No hay orden activa para confirmar.'),
            );
          }

          return Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      children: [
                        const Icon(
                          Icons.assignment_turned_in_outlined,
                          size: 48,
                          color: AppColors.primary,
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'Resumen de la Solicitud',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const Divider(height: 30),
                        _RowInfo('Código de Orden', draft.orderCode),
                        const SizedBox(height: 12),
                        _RowInfo('Cantidad de Ítems', '${draft.items.length}'),
                        const SizedBox(height: 12),
                        _RowInfo('Estado Actual', 'BORRADOR'),
                      ],
                    ),
                  ),
                ),

                const Spacer(),

                SizedBox(
                  height: 56,
                  child: FilledButton.icon(
                    onPressed:
                        state.isLoadingAction
                            ? null
                            : () {
                              // Acción de Confirmar
                              context.read<OrderBloc>().add(
                                OrderConfirm(draft.id),
                              );
                            },
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    icon:
                        state.isLoadingAction
                            ? const SizedBox(
                              width: 24,
                              height: 24,
                              child: CircularProgressIndicator(
                                color: Colors.white,
                              ),
                            )
                            : const Icon(Icons.check_circle),
                    label: Text(
                      state.isLoadingAction
                          ? 'PROCESANDO...'
                          : 'CONFIRMAR Y ENVIAR',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _RowInfo extends StatelessWidget {
  final String label;
  final String value;

  const _RowInfo(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(color: Colors.grey[600])),
        Text(
          value,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
      ],
    );
  }
}

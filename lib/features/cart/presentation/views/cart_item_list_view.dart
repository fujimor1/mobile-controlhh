import 'package:controlhh/features/order/domain/entities/order_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../config/theme/app_colors.dart';

// Importamos la lógica desde ORDER
import '../../../../features/order/presentation/bloc/order_bloc.dart';

class CartItemListView extends StatefulWidget {
  const CartItemListView({super.key});

  @override
  State<CartItemListView> createState() => _CartItemListViewState();
}

class _CartItemListViewState extends State<CartItemListView> {
  
  @override
  void initState() {
    super.initState();
    // Cargar datos al iniciar la vista
    context.read<OrderBloc>().add(OrderLoadDraft());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mi Carrito'),
      ),
      body: BlocBuilder<OrderBloc, OrderState>(
        builder: (context, state) {
          final draft = state.currentDraft;

          // 1. Loading
          if (state.status == OrderStatus.loading && draft == null) {
            return const Center(child: CircularProgressIndicator());
          }

          // 2. Vacío
          if (draft == null || draft.items.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.remove_shopping_cart, size: 64, color: Colors.grey),
                  const SizedBox(height: 16),
                  const Text('El carrito está vacío'),
                  TextButton(
                    onPressed: () => context.go('/'), // Ir al catálogo
                    child: const Text('Ir a productos'),
                  ),
                ],
              ),
            );
          }

          // 3. Lista con Datos
          return ListView.separated(
            padding: const EdgeInsets.only(bottom: 80, left: 16, right: 16, top: 16),
            itemCount: draft.items.length,
            separatorBuilder: (_, __) => const Divider(height: 1),
            itemBuilder: (context, index) {
              final item = draft.items[index];
              return _CartItemTile(item: item);
            },
          );
        },
      ),
      // Botón para ir a Checkout
      floatingActionButton: BlocBuilder<OrderBloc, OrderState>(
        builder: (context, state) {
          final hasItems = state.currentDraft?.items.isNotEmpty ?? false;
          return hasItems 
            ? FloatingActionButton.extended(
                onPressed: () {
                  // Navegamos al CheckoutScreen
                  context.pushNamed('checkout_screen');
                },
                label: const Text('IR A PAGAR'),
                icon: const Icon(Icons.arrow_forward),
                backgroundColor: AppColors.primary,
              )
            : const SizedBox.shrink();
        },
      ),
    );
  }
}

class _CartItemTile extends StatelessWidget {
  final OrderItem item;

  const _CartItemTile({required this.item});

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: Key('cart_item_${item.id}'),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        color: Colors.red[100],
        child: const Icon(Icons.delete_outline, color: Colors.red),
      ),
      onDismissed: (_) {
        context.read<OrderBloc>().add(OrderDeleteItem(item.id));
      },
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(vertical: 8),
        leading: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: Colors.grey[100],
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Icon(Icons.inventory_2_outlined, color: Colors.grey),
        ),
        title: Text(
          item.productName ?? 'Producto #${item.productId}',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(item.productCode ?? 'S/C'),
        trailing: Container(
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey[300]!),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                icon: const Icon(Icons.remove, size: 16),
                onPressed: () {
                  if (item.quantity > 1) {
                    context.read<OrderBloc>().add(
                      OrderUpdateItem(itemId: item.id, quantity: item.quantity - 1)
                    );
                  }
                },
                constraints: const BoxConstraints(),
                padding: const EdgeInsets.all(8),
              ),
              Text('${item.quantity}', style: const TextStyle(fontWeight: FontWeight.bold)),
              IconButton(
                icon: const Icon(Icons.add, size: 16),
                onPressed: () {
                  context.read<OrderBloc>().add(
                    OrderUpdateItem(itemId: item.id, quantity: item.quantity + 1)
                  );
                },
                constraints: const BoxConstraints(),
                padding: const EdgeInsets.all(8),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
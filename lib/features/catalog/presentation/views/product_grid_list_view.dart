import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../config/theme/app_colors.dart';

// Imports de tus BloCs
import '../bloc/catalog_bloc.dart';
import '../../../order/presentation/bloc/order_bloc.dart'; // Para el contador del carrito

class ProductGridListView extends StatelessWidget {
  const ProductGridListView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Catálogo'),
        actions: [
          // --- BOTÓN DEL CARRITO CON BADGE ---
          BlocBuilder<OrderBloc, OrderState>(
            builder: (context, state) {
              // Calculamos cuántos ítems únicos hay en el borrador
              final itemCount = state.currentDraft?.items.length ?? 0;
              
              return IconButton(
                icon: Badge(
                  label: Text('$itemCount'),
                  isLabelVisible: itemCount > 0, // Solo visible si hay items
                  backgroundColor: Colors.red,
                  child: const Icon(Icons.shopping_cart_outlined),
                ),
                onPressed: () {
                  // Navegamos a la pantalla del Carrito
                  // Asegúrate que 'cart_screen' sea el 'name' en tu app_router.dart
                  context.pushNamed('cart_screen'); 
                },
              );
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      // --- LISTA DE PRODUCTOS ---
      body: BlocBuilder<CatalogBloc, CatalogState>(
        builder: (context, state) {
          if (state.status == CatalogStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state.status == CatalogStatus.failure) {
            return Center(child: Text('Error: ${state.errorMessage}'));
          }
          if (state.products.isEmpty) {
            return const Center(child: Text('No hay productos disponibles.'));
          }

          return GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.75,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
            ),
            itemCount: state.products.length,
            itemBuilder: (context, index) {
              final product = state.products[index];
              return _ProductCard(product: product);
            },
          );
        },
      ),
    );
  }
}

// Widget auxiliar para la tarjeta (para mantener limpio el código)
class _ProductCard extends StatelessWidget {
  final dynamic product; // Usa tu tipo 'Product' aquí

  const _ProductCard({required this.product});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () {
            // Navegar al detalle
            context.pushNamed(
              'product_detail_screen',
              pathParameters: {'id': product.id.toString()},
            );
          },
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // 1. Imagen / Icono Placeholder
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.05),
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                  ),
                  child: Center(
                    child: Icon(
                      Icons.inventory_2, // Icono genérico
                      size: 48,
                      color: AppColors.primary.withOpacity(0.5),
                    ),
                  ),
                ),
              ),
              // 2. Textos
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.name,
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      product.code,
                      style: TextStyle(color: Colors.grey[600], fontSize: 12),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
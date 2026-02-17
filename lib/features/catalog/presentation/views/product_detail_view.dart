import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../config/theme/app_colors.dart';

// --- IMPORTS DE LÓGICA ---
import '../../domain/entities/product.dart'; // Importa la entidad base
import '../bloc/catalog_bloc.dart';
import '../../../order/presentation/bloc/order_bloc.dart'; // Para agregar al carrito

class ProductDetailView extends StatefulWidget {
  final String productId;

  const ProductDetailView({super.key, required this.productId});

  @override
  State<ProductDetailView> createState() => _ProductDetailViewState();
}

class _ProductDetailViewState extends State<ProductDetailView> {
  // Estado local para el selector de cantidad
  int _quantity = 1;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CatalogBloc, CatalogState>(
      builder: (context, state) {
        // --- CORRECCIÓN DEL ERROR ---
        // 1. Parseamos el ID que viene como String a Int
        final idParsed = int.tryParse(widget.productId);
        
        // 2. Buscamos el producto de forma segura usando try-catch
        // Esto evita el error de tipos en 'orElse'
        Product? product;
        try {
          if (idParsed != null) {
            product = state.products.firstWhere((p) => p.id == idParsed);
          }
        } catch (e) {
          product = null;
        }

        // 3. Si no se encuentra, mostramos pantalla de error
        if (product == null) {
          return Scaffold(
            appBar: AppBar(title: const Text('Producto no encontrado')),
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, size: 48, color: Colors.red),
                  const SizedBox(height: 16),
                  const Text('El producto no existe o no se cargó correctamente.'),
                  TextButton(
                    onPressed: () => context.pop(),
                    child: const Text('Volver'),
                  )
                ],
              ),
            ),
          );
        }

        // 4. Si existe, mostramos el detalle completo
        return Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            title: const Text('Detalle de Producto'),
            actions: [
              // Botón de editar (Lleva a la pantalla de gestión)
              IconButton(
                icon: const Icon(Icons.edit),
                onPressed: () {
                   context.pushNamed(
                     'product_edit_screen', 
                     pathParameters: {'productId': widget.productId}
                   );
                },
              )
            ],
          ),
          body: Column(
            children: [
              // --- CONTENIDO CON SCROLL (Detalles) ---
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Header con Icono Grande
                      Container(
                        height: 220,
                        color: AppColors.primary.withOpacity(0.05),
                        child: Center(
                          child: Icon(
                            Icons.inventory_2_outlined, // Icono de producto
                            size: 100,
                            color: AppColors.primary.withOpacity(0.8),
                          ),
                        ),
                      ),
                      
                      // Información del Producto
                      Padding(
                        padding: const EdgeInsets.all(24.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Chip de la Línea
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: Colors.blue[50],
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                product.line,
                                style: const TextStyle(
                                  color: Colors.blue, 
                                  fontWeight: FontWeight.bold
                                ),
                              ),
                            ),
                            const SizedBox(height: 16),
                            
                            // Nombre
                            Text(
                              product.name,
                              style: const TextStyle(
                                fontSize: 24, 
                                fontWeight: FontWeight.bold,
                                height: 1.2
                              ),
                            ),
                            const SizedBox(height: 8),
                            
                            // Código
                            Row(
                              children: [
                                Icon(Icons.qr_code, size: 16, color: Colors.grey[600]),
                                const SizedBox(width: 4),
                                Text(
                                  'Código: ${product.code}',
                                  style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                                ),
                              ],
                            ),
                            
                            const SizedBox(height: 24),
                            const Divider(),
                            const SizedBox(height: 16),
                            
                            // Detalles adicionales
                            _InfoRow(label: 'Presentación', value: product.presentation),
                            const SizedBox(height: 12),
                            // Aquí puedes agregar más filas si tu entidad Product tiene más datos
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // --- BARRA INFERIOR DE ACCIÓN (FOOTER) ---
              Container(
                padding: const EdgeInsets.all(16) + EdgeInsets.only(bottom: MediaQuery.of(context).padding.bottom),
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      offset: const Offset(0, -4),
                      blurRadius: 10,
                    )
                  ],
                ),
                child: Row(
                  children: [
                    // Selector de Cantidad (- 1 +)
                    Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey[300]!),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.remove),
                            onPressed: () {
                              if (_quantity > 1) {
                                setState(() => _quantity--);
                              }
                            },
                            color: Colors.grey[700],
                          ),
                          SizedBox(
                            width: 30,
                            child: Text(
                              '$_quantity',
                              textAlign: TextAlign.center,
                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.add),
                            onPressed: () {
                              setState(() => _quantity++);
                            },
                            color: AppColors.primary,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 16),

                    // Botón Principal: AGREGAR AL PEDIDO
                    Expanded(
                      child: SizedBox(
                        height: 54,
                        child: FilledButton.icon(
                          onPressed: () {
                            // 1. Enviar evento al OrderBloc
                            context.read<OrderBloc>().add(
                              OrderAddItem(
                                productId: product!.id, // Usamos ! porque ya validamos que no es null
                                quantity: _quantity,
                              )
                            );

                            // 2. Feedback Visual (SnackBar)
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Agregado: ${product.name} (x$_quantity)'),
                                backgroundColor: Colors.green,
                                behavior: SnackBarBehavior.floating,
                                duration: const Duration(seconds: 2),
                              ),
                            );
                            
                            // Opcional: Si quieres que regrese al catálogo al agregar, descomenta esto:
                            // context.pop();
                          },
                          icon: const Icon(Icons.add_shopping_cart),
                          label: const Text('AGREGAR AL PEDIDO'),
                          style: FilledButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                            textStyle: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

// Widget auxiliar para filas de texto (limpieza de código)
class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(color: Colors.grey[600], fontSize: 15)),
        Text(value, style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 16)),
      ],
    );
  }
}
// import 'package:controlhh/config/theme/app_colors.dart';
// import 'package:flutter/material.dart';

// class CatalogFilterView extends StatelessWidget {
//   const CatalogFilterView({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Búsqueda y Filtros'),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Barra de Búsqueda
//             TextFormField(
//               decoration: const InputDecoration(
//                 labelText: 'Buscar por nombre o código...',
//                 prefixIcon: Icon(Icons.search),
//               ),
//             ),
//             const SizedBox(height: 24),

//             // Filtro por Línea de Producto
//             Text('Filtrar por Línea', style: Theme.of(context).textTheme.titleLarge),
//             const SizedBox(height: 12),
//             Wrap(
//               spacing: 8.0,
//               runSpacing: 8.0,
//               children: [
//                 _FilterChip(label: 'Todos', isSelected: true),
//                 _FilterChip(label: 'Inyectables', isSelected: false),
//                 _FilterChip(label: 'Polvos', isSelected: false),
//                 _FilterChip(label: 'Jarabes', isSelected: false),
//               ],
//             ),

//             const Spacer(),

//             // Botón de Aplicar Filtros
//             ElevatedButton(
//               onPressed: () {
//                 // Aquí el Bloc/Provider aplicaría el filtro y volvería a la lista
//               },
//               child: const Text('APLICAR FILTROS'),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// // Sub-widget para los chips de filtro
// class _FilterChip extends StatelessWidget {
//   final String label;
//   final bool isSelected;

//   const _FilterChip({required this.label, required this.isSelected});

//   @override
//   Widget build(BuildContext context) {
//     return FilterChip(
//       label: Text(label),
//       selected: isSelected,
//       selectedColor: AppColors.primaryLight,
//       checkmarkColor: Colors.white,
//       labelStyle: TextStyle(color: isSelected ? Colors.white : AppColors.textPrimary),
//       onSelected: (bool value) {},
//     );
//   }
// }

import 'package:flutter/material.dart';
import '../../../../config/theme/app_colors.dart';
import 'product_grid_list_view.dart'; // Llamamos a la lista

class CatalogFilterView extends StatelessWidget {
  const CatalogFilterView({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: Colors.grey[50], // Fondo suave para toda la pantalla
      appBar: AppBar(
        title: const Text('Catálogo de Productos'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: () {
              // TODO: Implementar filtros avanzados (por línea, stock, etc.)
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // --- 1. BARRA DE BÚSQUEDA ---
          Container(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            color: Colors.white,
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Buscar por nombre, código...',
                hintStyle: textTheme.bodyMedium?.copyWith(color: Colors.grey),
                prefixIcon: const Icon(Icons.search, color: Colors.grey),
                filled: true,
                fillColor: Colors.grey[100],
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 12),
              ),
              onChanged: (value) {
                // TODO: Conectar evento de búsqueda en el Bloc
                // context.read<CatalogBloc>().add(CatalogSearchProduct(value));
              },
            ),
          ),

          // --- 2. LISTA DE PRODUCTOS (GRID) ---
          // Usamos Expanded para que la lista ocupe todo el espacio restante
          const Expanded(
            child: ProductGridListView(),
          ),
        ],
      ),
      
      // Botón para agregar nuevo producto (si eres admin)
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Navegación al formulario de creación (aún por implementar)
          // context.push('/catalog/create');
        },
        backgroundColor: AppColors.primary,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}
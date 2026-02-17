import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart'; // Importante importar go_router

class ModuleGridCardView extends StatelessWidget {
  const ModuleGridCardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Panel de Control')),
      body: GridView.count(
        crossAxisCount: 2,
        padding: const EdgeInsets.all(16),
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        children: [
          // 1. Botón Catálogo
          _ModuleCard(
            title: 'Catálogo', 
            icon: Icons.inventory_2,
            onTap: () => context.go('/'), // Salta a la Rama 0
          ),
          
          // 2. Botón Personal
          _ModuleCard(
            title: 'Personal', 
            icon: Icons.people,
            onTap: () => context.go('/admin_dashboard_screen/staff_directory_screen'), // Sub-ruta de Admin
          ),
          
          // 3. Botón Mapa de Producción
          _ModuleCard(
            title: 'Mapa de Prod.', 
            icon: Icons.account_tree,
            onTap: () => context.go('/production_map_screen'), // Salta a la Rama 2
          ),
          
          // 4. Botón Órdenes
          _ModuleCard(
            title: 'Órdenes', 
            icon: Icons.shopping_bag,
            onTap: () => context.go('/cart_screen/orders_screen'), // Salta a la Rama 1
          ),
        ],
      ),
    );
  }
}

class _ModuleCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final VoidCallback onTap; // Añadimos el callback para el tap

  const _ModuleCard({
    required this.title, 
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: onTap, // Aquí se ejecuta el context.go()
        borderRadius: BorderRadius.circular(12), // Para que el efecto de toque sea redondeado
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 48, color: Theme.of(context).colorScheme.primary),
            const SizedBox(height: 12),
            Text(title, style: Theme.of(context).textTheme.titleLarge),
          ],
        ),
      ),
    );
  }
}
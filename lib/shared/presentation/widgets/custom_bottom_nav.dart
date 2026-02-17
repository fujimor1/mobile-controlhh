import 'package:controlhh/config/theme/app_colors.dart';
import 'package:flutter/material.dart';

class CustomBottomNavigation extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onItemTapped;

  const CustomBottomNavigation({
    super.key,
    required this.currentIndex,
    required this.onItemTapped,
  });

  @override
  Widget build(BuildContext context) {
    // Usamos NavigationBar que es el estándar de Material 3
    return NavigationBar(
      selectedIndex: currentIndex,
      onDestinationSelected: onItemTapped,
      backgroundColor: AppColors.surface,
      indicatorColor: AppColors.primaryLight.withOpacity(0.2), // Fondo del ícono seleccionado
      destinations: const [
        // RAMA 0: Catálogo (Feature 2)
        NavigationDestination(
          icon: Icon(Icons.inventory_2_outlined),
          selectedIcon: Icon(Icons.inventory_2, color: AppColors.primary),
          label: 'Catálogo',
        ),

        // RAMA 1: E-Commerce (Feature 5)
        NavigationDestination(
          icon: Icon(Icons.shopping_cart_outlined),
          selectedIcon: Icon(Icons.shopping_cart, color: AppColors.primary),
          label: 'Pedidos',
        ),

        // RAMA 2: Estructura de Producción (Feature 4 y 6)
        NavigationDestination(
          icon: Icon(Icons.factory_outlined),
          selectedIcon: Icon(Icons.factory, color: AppColors.primary),
          label: 'Planta',
        ),

        // RAMA 3: Admin & HR (Feature 1 y 3)
        NavigationDestination(
          icon: Icon(Icons.admin_panel_settings_outlined),
          selectedIcon: Icon(Icons.admin_panel_settings, color: AppColors.primary),
          label: 'Admin',
        ),
      ],
    );
  }
}
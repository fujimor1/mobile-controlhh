import 'package:controlhh/config/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'staff_filter_view.dart'; 

class WorkerListView extends StatelessWidget {
  const WorkerListView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Directorio de Personal')),
      
      // --- NUEVO: BOTÓN FLOTANTE PARA AGREGAR PERSONAL ---
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Navegar a la pantalla de Creación (Ruta nueva que definimos en el router)
          // Usamos la ruta completa para mayor seguridad en deep linking
          context.go('/admin_dashboard_screen/staff_directory_screen/worker_management');
        },
        backgroundColor: AppColors.primary,
        child: const Icon(Icons.person_add, color: Colors.white),
      ),

      body: Column(
        children: [
          // Incluimos la vista de filtros arriba de la lista
          const StaffFilterView(),
          
          Expanded(
            child: ListView.builder(
              itemCount: 10,
              itemBuilder: (context, index) {
                // Datos simulados para visualización
                bool isPlanilla = index % 2 == 0;
                final workerId = 'WORKER-00$index';
                
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: isPlanilla ? AppColors.primaryLight : Colors.orange[100],
                      child: Icon(
                        Icons.person, 
                        color: isPlanilla ? AppColors.primary : Colors.orange[800]
                      ),
                    ),
                    title: Text(
                      'Juan Pérez $index', 
                      style: const TextStyle(fontWeight: FontWeight.bold)
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(isPlanilla ? 'Código: P-00$index' : 'Empresa: Adecco'),
                        Text(
                          isPlanilla ? 'Rol: Operario de Planta' : 'Rol: Limpieza Industrial',
                          style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                        ),
                      ],
                    ),
                    trailing: Chip(
                      label: Text(
                        isPlanilla ? 'Planilla' : 'Tercero',
                        style: TextStyle(
                          fontSize: 10, 
                          color: isPlanilla ? AppColors.primary : Colors.orange[900]
                        ),
                      ),
                      backgroundColor: isPlanilla 
                          ? AppColors.primaryLight.withOpacity(0.2) 
                          : Colors.orange[50],
                      padding: EdgeInsets.zero,
                    ),
                    onTap: () {
                      // Navegar al Detalle del Trabajador
                      context.push('/admin_dashboard_screen/staff_directory_screen/worker_detail/$workerId');
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
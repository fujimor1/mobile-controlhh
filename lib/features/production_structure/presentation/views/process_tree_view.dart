import 'package:controlhh/config/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ProcessTreeView extends StatelessWidget {
  const ProcessTreeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 16.0, bottom: 8.0),
      child: Column(
        children: [
          // PROCESO 1
          ExpansionTile(
            leading: const Icon(Icons.settings_suggest, color: AppColors.primaryLight),
            title: const Text('Proceso: Tableteado'),
            children: [
              // SUBPROCESO A
              ListTile(
                contentPadding: const EdgeInsets.only(left: 72.0, right: 16.0),
                leading: const Icon(Icons.precision_manufacturing, color: AppColors.textSecondary, size: 20),
                title: const Text('Subproceso: Calibración de Máquina'),
                trailing: const Icon(Icons.assignment_ind, color: AppColors.info),
                onTap: () {
                  // Aquí navegas a Feature 6: subprocess_assignment_screen
                  context.push('/production_map_screen/subprocess_assignment/SUB-123');
                },
              ),
              // SUBPROCESO B
              ListTile(
                contentPadding: const EdgeInsets.only(left: 72.0, right: 16.0),
                leading: const Icon(Icons.precision_manufacturing, color: AppColors.textSecondary, size: 20),
                title: const Text('Subproceso: Producción en Línea'),
                trailing: const Icon(Icons.assignment_ind, color: AppColors.info),
                onTap: () {},
              ),
            ],
          ),

          // PROCESO 2 (Ejemplo cerrado)
          const ExpansionTile(
            leading: Icon(Icons.settings_suggest, color: AppColors.primaryLight),
            title: Text('Proceso: Control de Calidad (QC)'),
            children: [
               ListTile(
                 contentPadding: EdgeInsets.only(left: 72.0, right: 16.0),
                 title: Text('Sin subprocesos activos'),
               )
            ],
          ),
        ],
      ),
    );
  }
}
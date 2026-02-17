import 'package:controlhh/config/theme/app_colors.dart';
import 'package:flutter/material.dart';

class SubprocessSelectorView extends StatelessWidget {
  const SubprocessSelectorView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Seleccionar Subproceso'),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              'Subprocesos Pendientes de Producción', 
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
          Expanded(
            child: ListView.separated(
              itemCount: 4, // Ejemplo de 4 subprocesos pendientes
              separatorBuilder: (_, __) => const Divider(),
              itemBuilder: (context, index) {
                return ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: AppColors.primaryLight,
                    child: Icon(Icons.settings, color: Colors.white),
                  ),
                  title: const Text('Calibración de Máquina A'),
                  subtitle: const Text('Etapa: Tableteado | Lote: LOTE-ORD-123'),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () {
                    // Aquí el router te llevaría a: subprocess_assignment_screen/:id
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
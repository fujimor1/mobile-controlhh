import 'package:flutter/material.dart';

class StageAccordionView extends StatelessWidget {
  const StageAccordionView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Estructura de Producción')),
      body: ListView(
        children: [
          ExpansionTile(
            leading: const Icon(Icons.factory),
            title: const Text('ETAPA 1: Fabricación'),
            children: [
              ExpansionTile(
                title: const Text('Proceso: Tableteado'),
                children: [
                  ListTile(
                    leading: const Icon(Icons.subdirectory_arrow_right),
                    title: const Text('Subproceso: Calibración de Máquina'),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () {
                      // Acción para ir a asignar personal a este subproceso
                    },
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
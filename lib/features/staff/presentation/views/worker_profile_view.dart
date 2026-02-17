import 'package:controlhh/config/theme/app_colors.dart';
import 'package:flutter/material.dart';

class WorkerProfileView extends StatelessWidget {
  final String workerId;

  const WorkerProfileView({super.key, required this.workerId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Perfil de Trabajador')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const CircleAvatar(radius: 50, child: Icon(Icons.person, size: 50)),
            const SizedBox(height: 16),
            Text('Juan Pérez', style: Theme.of(context).textTheme.displayLarge),
            Chip(label: const Text('Planilla'), backgroundColor: AppColors.primaryLight),
            const Divider(height: 32),
            ListTile(
              leading: const Icon(Icons.badge),
              title: const Text('Código Único'),
              subtitle: Text(workerId),
            ),
            const ListTile(
              leading: Icon(Icons.business),
              title: Text('Empresa'),
              subtitle: Text('Interna (Planta Principal)'),
            ),
          ],
        ),
      ),
    );
  }
}
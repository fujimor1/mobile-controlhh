import 'package:controlhh/config/theme/app_colors.dart';
import 'package:flutter/material.dart';

class SubprocessHeaderView extends StatelessWidget {
  final String orderCode;
  final String subprocessName;
  final int workersCount;

  const SubprocessHeaderView({
    super.key,
    required this.orderCode,
    required this.subprocessName,
    required this.workersCount,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      color: AppColors.surface,
      elevation: 1,
      shape: RoundedRectangleBorder(
        side: BorderSide(color: AppColors.primary.withOpacity(0.2)),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Fila 1: Código de Lote y Etiqueta
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'LOTE: $orderCode',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(color: AppColors.primary),
                ),
                Chip(
                  label: const Text('EN CURSO'),
                  backgroundColor: AppColors.success.withOpacity(0.1),
                  labelStyle: const TextStyle(color: AppColors.success, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const Divider(height: 24),
            
            // Fila 2: Nombre del subproceso actual
            Row(
              children: [
                const Icon(Icons.precision_manufacturing, color: AppColors.textSecondary, size: 20),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    subprocessName,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Fila 3: Trabajadores asignados
            Row(
              children: [
                const Icon(Icons.people, color: AppColors.textSecondary, size: 20),
                const SizedBox(width: 8),
                Text(
                  '$workersCount Trabajadores asignados',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
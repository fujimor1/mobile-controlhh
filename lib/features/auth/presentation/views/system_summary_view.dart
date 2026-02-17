import 'package:controlhh/config/theme/app_colors.dart';
import 'package:flutter/material.dart';

class SystemSummaryView extends StatelessWidget {
  const SystemSummaryView({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _SummaryStat(label: 'Órdenes Hoy', value: '12', color: AppColors.info),
            _SummaryStat(label: 'En Planta', value: '45', color: AppColors.success),
            _SummaryStat(label: 'Pausados', value: '3', color: AppColors.warning),
          ],
        ),
      ),
    );
  }
}

class _SummaryStat extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _SummaryStat({required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value, style: Theme.of(context).textTheme.displayLarge?.copyWith(color: color)),
        Text(label, style: Theme.of(context).textTheme.bodyMedium),
      ],
    );
  }
}
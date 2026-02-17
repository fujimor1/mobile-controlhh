import 'package:controlhh/features/production_control/presentation/bloc/execution/bloc/production_execution_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TimeAnalyticsView extends StatelessWidget {
  const TimeAnalyticsView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductionExecutionBloc, ProductionExecutionState>(
      builder: (context, state) {
        if (state.tracking == null) return const SizedBox();

        final tracking = state.tracking!;
        final duration = Duration(seconds: state.currentSeconds); // Usamos el tiempo vivo

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _StatCard(
              title: "Tiempo Total",
              value: "${duration.inHours}h ${duration.inMinutes.remainder(60)}m",
              color: Colors.blue,
              icon: Icons.timer,
            ),
            const SizedBox(height: 10),
            _StatCard(
              title: "Estado Actual",
              value: tracking.status,
              color: _getColorStatus(tracking.status),
              icon: Icons.info_outline,
            ),
            const SizedBox(height: 10),
            _StatCard(
              title: "Personal Activo",
              value: "${tracking.assignedWorkerIds.length} Personas",
              color: Colors.purple,
              icon: Icons.group,
            ),
            const Divider(height: 30),
            
            // Aquí podrías agregar una lista de logs si el backend te los enviara
            const Text("Detalle de Eventos", style: TextStyle(fontWeight: FontWeight.bold)),
            const ListTile(
              leading: Icon(Icons.history, color: Colors.grey),
              title: Text("Registro de actividad"),
              subtitle: Text("Disponible en reporte final"),
            ),
          ],
        );
      },
    );
  }

  Color _getColorStatus(String status) {
    switch (status) {
      case 'EN_PROGRESO': return Colors.green;
      case 'PAUSADO': return Colors.orange;
      case 'FINALIZADO': return Colors.red;
      default: return Colors.grey;
    }
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final Color color;
  final IconData icon;

  const _StatCard({required this.title, required this.value, required this.color, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(color: color.withOpacity(0.1), shape: BoxShape.circle),
          child: Icon(icon, color: color),
        ),
        title: Text(title, style: TextStyle(color: Colors.grey[600], fontSize: 14)),
        trailing: Text(value, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: color)),
      ),
    );
  }
}
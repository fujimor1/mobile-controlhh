import 'package:controlhh/features/production_control/presentation/bloc/execution/bloc/production_execution_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class WorkerSelectionView extends StatelessWidget {
  const WorkerSelectionView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductionExecutionBloc, ProductionExecutionState>(
      builder: (context, state) {
        // 1. Estado de carga inicial de trabajadores
        if (state.availableWorkers.isEmpty && state.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        // 2. Si por algún motivo no hay trabajadores en el sistema
        if (state.availableWorkers.isEmpty) {
          return const Center(
            child: Text("No se encontraron trabajadores en el sistema."),
          );
        }

        // 3. Obtenemos los IDs ya asignados desde el seguimiento (tracking)
        final assignedIds = state.tracking?.assignedWorkerIds ?? [];

        return Column(
          children: [
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text(
                "Seleccione el personal responsable para este subproceso:",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
              ),
            ),
            const Divider(height: 1),
            Expanded(
              child: ListView.builder(
                itemCount: state.availableWorkers.length,
                itemBuilder: (context, index) {
                  final worker = state.availableWorkers[index];
                  final isSelected = assignedIds.contains(worker.id);

                  return CheckboxListTile(
                    activeColor: Theme.of(context).primaryColor,
                    title: Text("${worker.nombres} ${worker.apellidos}"),
                    subtitle: Text("Tipo: ${worker.tipo}"),
                    secondary: CircleAvatar(
                      child: Text(worker.nombres[0]),
                    ),
                    value: isSelected,
                    onChanged: (bool? value) {
                      // Creamos una nueva lista basada en la actual
                      final newIds = List<int>.from(assignedIds);
                      
                      if (value == true) {
                        newIds.add(worker.id);
                      } else {
                        newIds.remove(worker.id);
                      }

                      // 4. Enviamos el evento al Bloc para actualizar en el Backend
                      context.read<ProductionExecutionBloc>().add(
                        UpdateWorkersEvent(newIds),
                      );
                    },
                  );
                },
              ),
            ),
            // Mensaje de ayuda para el usuario
            if (assignedIds.isEmpty)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                color: Colors.amber.shade100,
                child: const Text(
                  "⚠️ Debe asignar al menos un trabajador para iniciar el cronómetro.",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 12, color: Colors.amber),
                ),
              ),
          ],
        );
      },
    );
  }
}
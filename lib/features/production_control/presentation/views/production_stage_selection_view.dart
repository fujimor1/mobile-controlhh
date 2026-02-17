import 'package:controlhh/features/production_control/domain/entities/process.dart';
import 'package:controlhh/features/production_control/domain/entities/stage.dart';
import 'package:controlhh/features/production_control/presentation/bloc/hierarchy/bloc/production_hierarchy_bloc.dart';
import 'package:controlhh/features/production_control/presentation/bloc/hierarchy/bloc/production_hierarchy_event.dart';
import 'package:controlhh/features/production_control/presentation/bloc/hierarchy/bloc/production_hierarchy_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class ProductionStageSelectionView extends StatefulWidget {
  final int orderId;

  const ProductionStageSelectionView({super.key, required this.orderId});

  @override
  State<ProductionStageSelectionView> createState() =>
      _ProductionStageSelectionViewState();
}

class _ProductionStageSelectionViewState
    extends State<ProductionStageSelectionView> {
  @override
  void initState() {
    super.initState();
    // 1. Apenas nace la vista, disparamos el evento para pedir el JSON al backend
    context.read<ProductionHierarchyBloc>().add(LoadHierarchy(widget.orderId));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Seleccionar Proceso'),
        centerTitle: true,
      ),
      body: BlocBuilder<ProductionHierarchyBloc, ProductionHierarchyState>(
        builder: (context, state) {
          // Estado: Cargando
          if (state is ProductionHierarchyLoading ||
              state is ProductionHierarchyInitial) {
            return const Center(child: CircularProgressIndicator());
          }

          // Estado: Error (Ej. el servidor de Django está apagado)
          if (state is ProductionHierarchyError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.error_outline,
                    size: 60,
                    color: Colors.redAccent,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    state.message,
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.red),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton.icon(
                    icon: const Icon(Icons.refresh),
                    label: const Text('Reintentar'),
                    onPressed: () {
                      context.read<ProductionHierarchyBloc>().add(
                        LoadHierarchy(widget.orderId),
                      );
                    },
                  ),
                ],
              ),
            );
          }

          // Estado: Éxito
          if (state is ProductionHierarchyLoaded) {
            return _buildTabsMenu(state.stages);
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }

  // --- WIDGETS AUXILIARES PARA DIBUJAR LA UI ---

  Widget _buildTabsMenu(List<Stage> stages) {
    // Si la lista de etapas llega vacía
    if (stages.isEmpty) {
      return const Center(
        child: Text(
          'No hay etapas configuradas en la fábrica.',
          style: TextStyle(fontSize: 16, color: Colors.grey),
        ),
      );
    }

    return DefaultTabController(
      length: stages.length,
      child: Column(
        children: [
          // La barra de pestañas (Ej. Fabricación, Envasado)
          Container(
            color: Theme.of(context).primaryColor.withOpacity(0.05),
            child: TabBar(
              isScrollable: true,
              labelColor: Theme.of(context).primaryColor,
              unselectedLabelColor: Colors.grey,
              indicatorColor: Theme.of(context).primaryColor,
              indicatorWeight: 3,
              tabs: stages.map((stage) => Tab(text: stage.name)).toList(),
            ),
          ),
          // El contenido de cada pestaña
          Expanded(
            child: TabBarView(
              children:
                  stages
                      .map((stage) => _buildProcessList(stage.processes))
                      .toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProcessList(List<Process> processes) {
    // Si una etapa no tiene procesos adentro
    if (processes.isEmpty) {
      return const Center(
        child: Text(
          'No hay procesos en esta etapa.',
          style: TextStyle(color: Colors.grey),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(12.0),
      itemCount: processes.length,
      itemBuilder: (context, index) {
        final process = processes[index];

        // CASO A: El proceso NO TIENE subprocesos (Como tu Proceso2 del JSON)
        if (process.subprocesses.isEmpty) {
          return Card(
            elevation: 1,
            margin: const EdgeInsets.only(bottom: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            child: ListTile(
              leading: const Icon(
                Icons.warning_amber_rounded,
                color: Colors.orange,
              ),
              title: Text(
                process.name,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.grey,
                ),
              ),
              subtitle: const Text(
                'Sin subprocesos configurados en el sistema',
              ),
            ),
          );
        }

        // CASO B: El proceso SÍ TIENE subprocesos (Acordeón normal)
        return Card(
          elevation: 2,
          margin: const EdgeInsets.only(bottom: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          child: ExpansionTile(
            title: Text(
              process.name,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            leading: Icon(
              Icons.settings_suggest,
              color: Theme.of(context).primaryColor,
            ),
            childrenPadding: const EdgeInsets.only(bottom: 8),
            children:
                process.subprocesses.map((subprocess) {
                  return Column(
                    children: [
                      const Divider(height: 1, indent: 16, endIndent: 16),
                      ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 24,
                        ),
                        title: Text(subprocess.name),
                        trailing: const Icon(
                          Icons.play_circle_fill,
                          size: 28,
                          color: Colors.green,
                        ),
                        onTap: () {
                          context.goNamed(
                            'production_execution_screen',
                            pathParameters: {
                              'orderId': widget.orderId.toString(),
                              'subprocesoId': subprocess.id.toString(), // <-- Revisa que la "I" sea mayúscula y esté escrito tal cual
                            },
                          );
                        },
                      ),
                    ],
                  );
                }).toList(),
          ),
        );
      },
    );
  }
}

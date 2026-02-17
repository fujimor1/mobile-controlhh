import 'package:controlhh/features/production_control/presentation/bloc/execution/bloc/production_execution_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';

// --- Asegúrate de que las rutas relativas sean correctas ---
import '../views/stopwatch_control_view.dart';
import '../views/worker_selection_view.dart';
import '../views/time_analytics_view.dart';

class ProductionExecutionScreen extends StatelessWidget {
  static const String name = 'production_execution_screen'; // Útil para el router

  // 1. Ahora recibimos los dos parámetros como enteros (tal como los mandó el router)
  final int orderId;
  final int subprocesoId;

  const ProductionExecutionScreen({
    super.key, 
    required this.orderId,
    required this.subprocesoId,
  });

  @override
  Widget build(BuildContext context) {
    // Inicializamos el Bloc aquí para que esté disponible en las 3 vistas hijas
    return BlocProvider(
      create: (context) => GetIt.instance<ProductionExecutionBloc>()
        // 2. Le pasamos AMBOS IDs a tu evento de carga inicial
        ..add(LoadExecutionData(
          orderId: orderId, 
          subprocesoId: subprocesoId,
        )), 
      child: DefaultTabController(
        length: 3,
        child: Scaffold(
          appBar: AppBar(
            // Actualizamos el título para reflejar el item (producto)
            title: Text('Producto #$orderId'), 
            bottom: const TabBar(
              tabs: [
                Tab(icon: Icon(Icons.timer), text: "Control"),
                Tab(icon: Icon(Icons.group), text: "Operarios"),
                Tab(icon: Icon(Icons.analytics), text: "Resumen"),
              ],
            ),
          ),
          body: const TabBarView(
            children: [
              // Estas vistas ahora pueden acceder al BLoC y leer los IDs desde el estado
              StopwatchControlView(),
              WorkerSelectionView(),
              TimeAnalyticsView(),
            ],
          ),
        ),
      ),
    );
  }
}
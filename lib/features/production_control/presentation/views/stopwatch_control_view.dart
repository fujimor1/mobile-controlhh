import 'package:controlhh/features/production_control/presentation/bloc/execution/bloc/production_execution_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class StopwatchControlView extends StatelessWidget {
  const StopwatchControlView({super.key});

  // Helper para formatear los segundos acumulados en HH:MM:SS
  String _formatTime(int totalSeconds) {
    final duration = Duration(seconds: totalSeconds);
    String twoDigits(int n) => n.toString().padLeft(2, "0");
    String twoDigitMinutes = twoDigits(duration.inMinutes.remainder(60));
    String twoDigitSeconds = twoDigits(duration.inSeconds.remainder(60));
    return "${twoDigits(duration.inHours)}:$twoDigitMinutes:$twoDigitSeconds";
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductionExecutionBloc, ProductionExecutionState>(
      builder: (context, state) {
        // Mientras carga la info inicial del seguimiento
        if (state.tracking == null) {
          return const Center(child: CircularProgressIndicator());
        }

        final status = state.tracking!.status; // 'PENDIENTE', 'EN_PROGRESO', etc.
        final isRunning = status == 'EN_PROGRESO';
        final isPaused = status == 'PAUSADO';
        final isFinished = status == 'FINALIZADO';

        return Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "SUBPROCESO: ${state.tracking!.subprocessName.toUpperCase()}",
                style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.grey),
              ),
              const SizedBox(height: 30),
              
              // Cronómetro Digital (Tiempo vivo del Bloc)
              Container(
                padding: const EdgeInsets.all(40),
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 20,
                      spreadRadius: 5,
                    )
                  ],
                ),
                child: Text(
                  _formatTime(state.currentSeconds),
                  style: const TextStyle(
                    fontSize: 48, 
                    fontWeight: FontWeight.bold, 
                    fontFamily: 'monospace'
                  ),
                ),
              ),
              
              const SizedBox(height: 50),

              // Panel de Control Reactivo al Backend
              if (!isFinished)
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    // Botón INICIAR o REANUDAR
                    if (status == 'PENDIENTE' || isPaused)
                      _ControlButton(
                        icon: Icons.play_arrow,
                        color: Colors.green,
                        label: isPaused ? "REANUDAR" : "INICIAR",
                        onPressed: () {
                          final event = isPaused ? 'REANUDAR' : 'INICIO';
                          context.read<ProductionExecutionBloc>().add(ExecutionTimerEvent(event));
                        },
                      ),

                    // Botón PAUSAR
                    if (isRunning)
                      _ControlButton(
                        icon: Icons.pause,
                        color: Colors.orange,
                        label: "PAUSAR",
                        onPressed: () => context.read<ProductionExecutionBloc>().add(ExecutionTimerEvent('PAUSA')),
                      ),

                    // Botón FINALIZAR
                    _ControlButton(
                      icon: Icons.stop,
                      color: Colors.red,
                      label: "FINALIZAR",
                      onPressed: () => _showFinishDialog(context),
                    ),
                  ],
                )
              else
                const Column(
                  children: [
                    Icon(Icons.check_circle, color: Colors.green, size: 60),
                    SizedBox(height: 10),
                    Text("PROCESO COMPLETADO", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.green)),
                  ],
                ),
            ],
          ),
        );
      },
    );
  }

  void _showFinishDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (docContext) => AlertDialog(
        title: const Text("¿Finalizar proceso?"),
        content: const Text("Esta acción registrará el tiempo final en el servidor y no se podrá deshacer."),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(docContext),
            child: const Text("CANCELAR"),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              context.read<ProductionExecutionBloc>().add(ExecutionTimerEvent('FIN'));
              Navigator.pop(docContext);
            },
            child: const Text("SÍ, FINALIZAR"),
          ),
        ],
      ),
    );
  }
}

class _ControlButton extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String label;
  final VoidCallback onPressed;

  const _ControlButton({
    required this.icon, 
    required this.color, 
    required this.label, 
    required this.onPressed
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        FloatingActionButton(
          heroTag: label,
          onPressed: onPressed,
          backgroundColor: color,
          child: Icon(icon, color: Colors.white, size: 30),
        ),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500)),
      ],
    );
  }
}
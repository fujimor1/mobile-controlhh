import 'process.dart';

class Stage {
  final int id;
  final String name;
  final int sequenceOrder;
  final List<Process> processes;

  Stage({
    required this.id,
    required this.name,
    required this.sequenceOrder,
    required this.processes,
  });
}
import 'subprocess.dart';

class Process {
  final int id;
  final String name;
  final int sequenceOrder;
  final List<Subprocess> subprocesses;

  Process({
    required this.id,
    required this.name,
    required this.sequenceOrder,
    required this.subprocesses,
  });
}
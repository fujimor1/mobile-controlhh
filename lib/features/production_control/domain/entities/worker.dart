import 'package:equatable/equatable.dart';

class Worker extends Equatable {
  final int id;
  final String nombres;
  final String apellidos;
  final String? codigo;
  final String tipo; // 'PLANILLA' o 'TERCERO'

  const Worker({
    required this.id,
    required this.nombres,
    required this.apellidos,
    this.codigo,
    required this.tipo,
  });

  @override
  List<Object?> get props => [id, nombres, apellidos, codigo, tipo];

  // Helper para mostrar el nombre completo en la UI
  String get fullName => '$nombres $apellidos';
}
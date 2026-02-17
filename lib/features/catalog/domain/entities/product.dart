import 'package:equatable/equatable.dart';

class Product extends Equatable {
  final int id;              // Necesario para la navegación (Django siempre lo manda)
  final String code;         // 'codigo'
  final String name;         // 'nombre'
  final String presentation; // 'presentacion'
  final String line;         // 'linea'

  const Product({
    required this.id,
    required this.code,
    required this.name,
    required this.presentation,
    required this.line,
  });

  @override
  List<Object?> get props => [id, code, name, presentation, line];
}
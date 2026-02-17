import '../../domain/entities/product.dart';

class ProductModel extends Product {
  const ProductModel({
    required super.id,
    required super.code,
    required super.name,
    required super.presentation,
    required super.line,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      // Django siempre envía el 'id' numérico por defecto
      id: json['id'] is int ? json['id'] : int.parse(json['id'].toString()),
      
      // Mapeo exacto a tus 4 atributos del Backend
      // Usamos '??' para evitar que la app explote si algún campo viene null
      // name: json['nombre'] ?? 'Sin Nombre',
      // code: json['codigo'] ?? 'S/C',
      // line: json['linea'] ?? 'General',
      // presentation: json['presentacion'] ?? 'Unidad',
      name: json['nombre']?.toString() ?? 'Sin Nombre',
      code: json['codigo']?.toString() ?? 'S/C', 
      line: json['linea']?.toString() ?? 'General',
      presentation: json['presentacion']?.toString() ?? 'Unidad',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nombre': name,
      'codigo': code,
      'linea': line,
      'presentacion': presentation,
    };
  }
}
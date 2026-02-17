import 'package:flutter/material.dart';
import '../views/product_form_view.dart';

class ProductManagementScreen extends StatelessWidget {
  static const String name = 'product_management_screen';
  
  // Si fuera null es "Crear", si tiene ID es "Editar"
  final String? productId; 

  const ProductManagementScreen({super.key, this.productId});

  @override
  Widget build(BuildContext context) {
    return ProductFormView(productId: productId);
  }
}
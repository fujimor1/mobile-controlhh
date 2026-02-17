import 'package:flutter/material.dart';
import '../views/product_detail_view.dart';

class ProductDetailScreen extends StatelessWidget {
  static const String name = 'product_detail_screen';
  
  // Recibe el ID desde el GoRouter
  final String productId;

  const ProductDetailScreen({super.key, required this.productId});

  @override
  Widget build(BuildContext context) {
    // Pasa el ID a la vista para que cargue los datos
    return ProductDetailView(productId: productId);
  }
}
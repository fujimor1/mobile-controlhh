import 'package:flutter/material.dart';
import '../views/product_grid_list_view.dart';

class HomeScreen extends StatelessWidget {
  static const String name = 'home_screen';

  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const ProductGridListView();
  }
}
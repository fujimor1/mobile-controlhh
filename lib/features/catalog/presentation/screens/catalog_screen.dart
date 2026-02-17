import 'package:flutter/material.dart';
import '../views/catalog_filter_view.dart';

class CatalogScreen extends StatelessWidget {
  static const String name = 'catalog_screen';

  const CatalogScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const CatalogFilterView();
  }
}
import 'package:flutter/material.dart';
import '../views/module_grid_card_view.dart'; // O la vista principal del dashboard

class AdminDashboardScreen extends StatelessWidget {
  static const String name = 'admin_dashboard_screen';

  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const ModuleGridCardView();
  }
}
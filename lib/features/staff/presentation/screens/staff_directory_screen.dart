import 'package:flutter/material.dart';
import '../views/worker_list_view.dart';

class StaffDirectoryScreen extends StatelessWidget {
  static const String name = 'staff_directory_screen';

  const StaffDirectoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const WorkerListView();
  }
}
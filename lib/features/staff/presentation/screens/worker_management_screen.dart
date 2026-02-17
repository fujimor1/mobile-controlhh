import 'package:flutter/material.dart';
import '../views/worker_form_view.dart';

class WorkerManagementScreen extends StatelessWidget {
  static const String name = 'worker_management_screen';
  final String? workerId;

  const WorkerManagementScreen({super.key, this.workerId});

  @override
  Widget build(BuildContext context) {
    return WorkerFormView(workerId: workerId);
  }
}
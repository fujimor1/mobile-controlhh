import 'package:flutter/material.dart';
import '../views/worker_profile_view.dart';

class WorkerDetailScreen extends StatelessWidget {
  static const String name = 'worker_detail_screen';
  final String workerId;

  const WorkerDetailScreen({super.key, required this.workerId});

  @override
  Widget build(BuildContext context) {
    return WorkerProfileView(workerId: workerId);
  }
}
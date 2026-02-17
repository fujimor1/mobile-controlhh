import 'package:flutter/material.dart';
import '../views/order_detail_view.dart';

class OrderTrackingScreen extends StatelessWidget {
  static const String name = 'order_tracking_screen';
  final String orderId;

  const OrderTrackingScreen({super.key, required this.orderId});

  @override
  Widget build(BuildContext context) {
    return OrderDetailView(orderId: orderId);
  }
}
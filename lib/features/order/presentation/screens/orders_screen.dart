import 'package:flutter/material.dart';
import '../views/order_list_view.dart';

class OrdersScreen extends StatelessWidget {
  static const String name = 'orders_screen';

  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const OrderListView();
  }
}
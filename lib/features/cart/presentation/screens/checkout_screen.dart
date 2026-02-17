import 'package:controlhh/features/cart/presentation/views/cart_summary_view.dart';
import 'package:flutter/material.dart';

class CheckoutScreen extends StatelessWidget {
  static const String name = 'checkout_screen';

  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Si más adelante necesitas pasar el ID del carrito, lo recibirías aquí.
    return const CartSummaryView();
  }
}
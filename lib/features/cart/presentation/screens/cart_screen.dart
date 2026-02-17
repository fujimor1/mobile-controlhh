import 'package:flutter/material.dart';
import '../views/cart_item_list_view.dart';

class CartScreen extends StatelessWidget {
  static const String name = 'cart_screen';

  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const CartItemListView();
  }
}
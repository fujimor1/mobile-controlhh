import 'package:flutter/material.dart';
import '../views/login_form_view.dart';

class LoginScreen extends StatelessWidget {
  static const String name = 'login_screen';

  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const LoginFormView();
  }
}
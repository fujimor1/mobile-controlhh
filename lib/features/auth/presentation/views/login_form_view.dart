// import 'package:flutter/material.dart';
// import 'package:go_router/go_router.dart';

// class LoginFormView extends StatelessWidget {
//   const LoginFormView({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Center(
//         child: Padding(
//           padding: const EdgeInsets.all(24.0),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Text('Sistema Híbrido', style: Theme.of(context).textTheme.displayLarge),
//               const SizedBox(height: 8),
//               Text('Inicia sesión para continuar', style: Theme.of(context).textTheme.bodyMedium),
//               const SizedBox(height: 32),
              
//               // Inputs que heredan el estilo de tu app_theme.dart
//               TextFormField(
//                 decoration: const InputDecoration(
//                   labelText: 'Usuario / Código',
//                   prefixIcon: Icon(Icons.person_outline),
//                 ),
//               ),
//               const SizedBox(height: 16),
//               TextFormField(
//                 obscureText: true,
//                 decoration: const InputDecoration(
//                   labelText: 'Contraseña',
//                   prefixIcon: Icon(Icons.lock_outline),
//                 ),
//               ),
//               const SizedBox(height: 32),
              
//               // Botón primario
//               ElevatedButton(
//                 onPressed: () {
//                   context.go('/admin_dashboard_screen');
//                 },
//                 child: const Text('INGRESAR'),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../config/theme/app_colors.dart';
import '../bloc/auth_bloc.dart';

class LoginFormView extends StatefulWidget {
  const LoginFormView({super.key});

  @override
  State<LoginFormView> createState() => _LoginFormViewState();
}

class _LoginFormViewState extends State<LoginFormView> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: BlocConsumer<AuthBloc, AuthState>(
            listener: (context, state) {
              if (state.errorMessage != null) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(state.errorMessage!),
                    backgroundColor: AppColors.error,
                  ),
                );
              }

              if (state.status == AuthStatus.authenticated &&
                  state.user != null) {
                final user = state.user!;

                if (user.isAdmin) {
                  context.go('/admin_dashboard_screen');
                } else if (user.isStaff) {
                  context.go('/production_map_screen');
                } else {
                  context.go('/');
                }
              }
            },
            builder: (context, state) {
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 80),

                  Icon(
                    Icons.hexagon_outlined,
                    size: 80,
                    color: AppColors.primary,
                  ),

                  const SizedBox(height: 16),

                  Text(
                    'Bienvenido',
                    textAlign: TextAlign.center,
                    style: textTheme.headlineMedium?.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 48),

                  TextFormField(
                    controller: emailController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: const InputDecoration(
                      labelText: 'Usuario / Correo',
                      prefixIcon: Icon(Icons.person_outline),
                    ),
                  ),

                  const SizedBox(height: 16),

                  TextFormField(
                    controller: passwordController,
                    obscureText: true,
                    decoration: const InputDecoration(
                      labelText: 'Contraseña',
                      prefixIcon: Icon(Icons.lock_outline),
                    ),
                  ),

                  const SizedBox(height: 32),

                  FilledButton(
                    onPressed: state.isLoading
                        ? null
                        : () {
                            context.read<AuthBloc>().add(
                                  AuthLoginUser(
                                    email: emailController.text.trim(),
                                    password:
                                        passwordController.text.trim(),
                                  ),
                                );
                          },
                    style: FilledButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      backgroundColor: AppColors.primary,
                    ),
                    child: state.isLoading
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : Text(
                            'INGRESAR',
                            style: textTheme.labelLarge?.copyWith(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1.0,
                            ),
                          ),
                  ),

                  const SizedBox(height: 40),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

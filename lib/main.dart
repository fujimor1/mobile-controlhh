import 'package:controlhh/features/catalog/presentation/bloc/catalog_bloc.dart';
import 'package:controlhh/features/order/presentation/bloc/order_bloc.dart';
import 'package:controlhh/features/production_control/presentation/bloc/execution/bloc/production_execution_bloc.dart';
import 'package:controlhh/features/production_control/presentation/bloc/hierarchy/bloc/production_hierarchy_bloc.dart';
import 'package:controlhh/features/production_control/presentation/bloc/production_control_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'config/router/app_router.dart';
import 'config/theme/app_theme.dart';
import 'config/injection_container.dart' as di; 
import 'features/auth/presentation/bloc/auth_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // 1. Inicializamos las dependencias
  await di.init();

  runApp(const BlocsProviders());
}

class BlocsProviders extends StatelessWidget {
  const BlocsProviders({super.key});

  @override
  Widget build(BuildContext context) {
    // 2. Inyectamos el AuthBloc en toda la app
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => di.sl<AuthBloc>()..add(AuthCheckStatus())),

        BlocProvider(create: (context) => di.sl<CatalogBloc>()..add(CatalogLoadProducts())),

        BlocProvider(create: (context) => di.sl<OrderBloc>()..add(OrderLoadHistory())),

        BlocProvider(create: (context) => di.sl<ProductionControlBloc>()..add(ProductionLoadQueue())),

        BlocProvider(create: (_) => di.sl<ProductionExecutionBloc>()),

        BlocProvider(create: (_) => di.sl<ProductionHierarchyBloc>()),
      ],
      child: const MyApp(),
    );
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Control HH App',
      debugShowCheckedModeBanner: false,
      routerConfig: appRouter,
      theme: AppTheme.lightTheme,
    );
  }
}
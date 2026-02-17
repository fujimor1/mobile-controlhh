import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

// --- IMPORTS SHARED ---
import '../../shared/presentation/widgets/custom_bottom_nav.dart';

// --- IMPORTS FEATURE 1: Auth & Admin ---
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/admin_dashboard_screen.dart';

// --- IMPORTS FEATURE 2: Catalog ---
import '../../features/catalog/presentation/screens/home_screen.dart';
import '../../features/catalog/presentation/screens/product_detail_screen.dart';
import '../../features/catalog/presentation/screens/product_management_screen.dart';
import '../../features/catalog/presentation/screens/catalog_screen.dart';

// --- IMPORTS FEATURE 3: Staff (HR) ---
import '../../features/staff/presentation/screens/staff_directory_screen.dart';
import '../../features/staff/presentation/screens/worker_detail_screen.dart';
import '../../features/staff/presentation/screens/worker_management_screen.dart';

// --- IMPORTS FEATURE 4: Production Structure ---
import '../../features/production_structure/presentation/screens/production_map_screen.dart';

// --- IMPORTS FEATURE 5: E-Commerce (Cart & Orders) ---
import '../../features/cart/presentation/screens/cart_screen.dart';
import '../../features/cart/presentation/screens/checkout_screen.dart';
import '../../features/order/presentation/screens/orders_screen.dart';
import '../../features/order/presentation/screens/order_tracking_screen.dart';

// --- IMPORTS FEATURE 6: Production Control (NUEVO ORDEN) ---
import '../../features/production_control/presentation/screens/production_dashboard_screen.dart';
import '../../features/production_control/presentation/screens/production_stage_selection_screen.dart'; // <-- NUEVA PANTALLA
import '../../features/production_control/presentation/screens/production_execution_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/login_screen',
  routes: [
    // ----------------------------------------------------------------
    // RUTAS INDEPENDIENTES (SIN SHELL / SIN NAVBAR)
    // ----------------------------------------------------------------
    GoRoute(
      path: '/login_screen',
      name: 'login_screen',
      builder: (context, state) => const LoginScreen(),
    ),

    // ----------------------------------------------------------------
    // RUTAS CON BARRA DE NAVEGACIÓN (STATEFUL SHELL)
    // ----------------------------------------------------------------
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return _ScaffoldWithNavBar(navigationShell: navigationShell);
      },
      branches: [
        // ==============================================================
        // RAMA 0: CATALOG (Feature 2)
        // ==============================================================
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/',
              name: 'home_screen',
              builder: (context, state) => const HomeScreen(),
              routes: [
                GoRoute(
                  path: 'product_detail/:id',
                  name: 'product_detail_screen',
                  builder: (context, state) => ProductDetailScreen(
                    productId: state.pathParameters['id']!,
                  ),
                ),
                GoRoute(
                  path: 'product_management_screen',
                  name: 'product_create_screen',
                  builder: (context, state) =>
                      const ProductManagementScreen(productId: null),
                ),
                GoRoute(
                  path: 'product_management_screen/:productId',
                  name: 'product_edit_screen',
                  builder: (context, state) => ProductManagementScreen(
                    productId: state.pathParameters['productId'],
                  ),
                ),
                GoRoute(
                  path: 'catalog_screen',
                  name: 'catalog_screen',
                  builder: (context, state) => const CatalogScreen(),
                ),
              ],
            ),
          ],
        ),

        // ==============================================================
        // RAMA 1: E-COMMERCE (Feature 5)
        // ==============================================================
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/orders',
              name: 'orders_screen',
              builder: (context, state) => const OrdersScreen(),
              routes: [
                // 1. RUTA DEL CARRITO
                GoRoute(
                  path: 'cart',
                  name: 'cart_screen',
                  builder: (context, state) => const CartScreen(),
                  routes: [
                    GoRoute(
                      path: 'checkout',
                      name: 'checkout_screen',
                      builder: (context, state) => const CheckoutScreen(),
                    ),
                  ],
                ),
                // 2. RUTA DE TRACKING
                GoRoute(
                  path: 'tracking/:orderId',
                  name: 'order_tracking_screen',
                  builder: (context, state) => OrderTrackingScreen(
                    orderId: state.pathParameters['orderId']!,
                  ),
                ),
              ],
            ),
          ],
        ),

        // ==============================================================
        // RAMA 2: PRODUCTION CONTROL (Feature 6 - PLANTA)
        // ==============================================================
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/production_dashboard',
              name: 'production_dashboard_screen',
              builder: (context, state) => const ProductionDashboardScreen(),
              routes: [
                // 1. NUEVA RUTA: Selección de Etapa y Proceso
                GoRoute(
                  path: 'stage_selection/:orderId',
                  // Usamos un string directo aquí para el nombre, o puedes usar la variable estática de la clase
                  name: 'production_stage_selection_screen', 
                  builder: (context, state) => ProductionStageSelectionScreen(
                    // Convertimos el parámetro de la URL a int
                    orderId: int.parse(state.pathParameters['orderId']!),
                  ),
                  routes: [
                    // 2. RUTA MODIFICADA: El Cronómetro
                    // Ahora es hija de la selección de etapa, recibe ambos IDs en la URL
                    GoRoute(
                      path: 'execution/:subprocesoId',
                      name: 'production_execution_screen',
                      builder: (context, state) => ProductionExecutionScreen(
                        // Extraemos el item de la ruta padre y el subproceso de la ruta actual
                        orderId: int.parse(state.pathParameters['orderId']!),
                        subprocesoId: int.parse(state.pathParameters['subprocesoId']!),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),

        // ==============================================================
        // RAMA 3: PRODUCTION STRUCTURE (Feature 4 - CONFIGURACIÓN)
        // ==============================================================
        // Mapa de la planta / Configuración estructural
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/production_map_screen',
              name: 'production_map_screen',
              builder: (context, state) => const ProductionMapScreen(),
            ),
          ],
        ),

        // ==============================================================
        // RAMA 4: ADMIN & HR (Feature 1 & 3)
        // ==============================================================
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/admin_dashboard_screen',
              name: 'admin_dashboard_screen',
              builder: (context, state) => const AdminDashboardScreen(),
              routes: [
                GoRoute(
                  path: 'staff_directory_screen',
                  name: 'staff_directory_screen',
                  builder: (context, state) => const StaffDirectoryScreen(),
                  routes: [
                    GoRoute(
                      path: 'worker_detail/:workerId',
                      name: 'worker_detail_screen',
                      builder: (context, state) => WorkerDetailScreen(
                        workerId: state.pathParameters['workerId']!,
                      ),
                    ),
                    GoRoute(
                      path: 'worker_management',
                      name: 'worker_create_screen',
                      builder: (context, state) =>
                          const WorkerManagementScreen(workerId: null),
                    ),
                    GoRoute(
                      path: 'worker_management/:workerId',
                      name: 'worker_edit_screen',
                      builder: (context, state) => WorkerManagementScreen(
                        workerId: state.pathParameters['workerId'],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ],
    ),
  ],
);

class _ScaffoldWithNavBar extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const _ScaffoldWithNavBar({required this.navigationShell});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: CustomBottomNavigation(
        currentIndex: navigationShell.currentIndex,
        onItemTapped: (index) {
          navigationShell.goBranch(
            index,
            initialLocation: index == navigationShell.currentIndex,
          );
        },
      ),
    );
  }
}
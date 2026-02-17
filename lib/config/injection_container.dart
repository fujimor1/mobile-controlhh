import 'package:controlhh/features/production_control/domain/usecases/assign_workers.dart';
import 'package:controlhh/features/production_control/domain/usecases/control_time.dart';
import 'package:controlhh/features/production_control/domain/usecases/get_production_hierarchy_usecase.dart';
import 'package:controlhh/features/production_control/domain/usecases/get_tracking_by_order.dart';
import 'package:controlhh/features/production_control/domain/usecases/get_workers.dart';
import 'package:controlhh/features/production_control/presentation/bloc/execution/bloc/production_execution_bloc.dart';
import 'package:controlhh/features/production_control/presentation/bloc/hierarchy/bloc/production_hierarchy_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:controlhh/core/networks/dio_client.dart';

// --- Auth ---
import 'package:controlhh/features/auth/data/datasource/auth_remote_datasource.dart';
import 'package:controlhh/features/auth/data/repositories/auth_repository.dart';
import 'package:controlhh/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:controlhh/features/auth/domain/usecases/check_auth_status.dart';
import 'package:controlhh/features/auth/domain/usecases/login_user.dart';
import 'package:controlhh/features/auth/presentation/bloc/auth_bloc.dart';

// --- Catalog ---
import 'package:controlhh/features/catalog/data/datasources/catalog_remote_datasource.dart';
import 'package:controlhh/features/catalog/data/repositories/catalog_repository.dart';
import 'package:controlhh/features/catalog/data/repositories/catalog_repository_impl.dart';
import 'package:controlhh/features/catalog/domain/usecases/create_product.dart';
import 'package:controlhh/features/catalog/domain/usecases/get_all_products.dart';
import 'package:controlhh/features/catalog/domain/usecases/update_product.dart';
import 'package:controlhh/features/catalog/presentation/bloc/catalog_bloc.dart';

// --- Order ---
import 'package:controlhh/features/order/data/datasource/order_remote_datasource.dart';
import 'package:controlhh/features/order/data/repositories/order_repository.dart';
import 'package:controlhh/features/order/data/repositories/order_repository_impl.dart';
import 'package:controlhh/features/order/domain/usecases/add_item_to_draft.dart';
import 'package:controlhh/features/order/domain/usecases/confirm_order.dart';
import 'package:controlhh/features/order/domain/usecases/delete_order_item.dart';
import 'package:controlhh/features/order/domain/usecases/get_current_draft.dart';
import 'package:controlhh/features/order/domain/usecases/get_orders_history.dart';
import 'package:controlhh/features/order/domain/usecases/update_order_item.dart';
import 'package:controlhh/features/order/presentation/bloc/order_bloc.dart';

// --- Production Control ---
import 'package:controlhh/features/production_control/data/datasource/production_control_remote_datasource.dart';
import 'package:controlhh/features/production_control/data/repositories/production_control_repository.dart';
import 'package:controlhh/features/production_control/data/repositories/production_control_repository_impl.dart';
import 'package:controlhh/features/production_control/domain/usecases/finish_production.dart';
import 'package:controlhh/features/production_control/domain/usecases/get_production_queue.dart';
import 'package:controlhh/features/production_control/domain/usecases/start_production.dart';
import 'package:controlhh/features/production_control/presentation/bloc/production_control_bloc.dart';
// Importa el nuevo bloc

final sl = GetIt.instance;

Future<void> init() async {
  // ================================================================
  // CORE
  // ================================================================
  sl.registerLazySingleton(() => DioClient());

  // ================================================================
  // FEATURE: AUTH
  // ================================================================
  sl.registerFactory(() => AuthBloc(
        loginUser: sl(),
        checkAuthStatus: sl(),
        authRepository: sl(),
      ));

  sl.registerLazySingleton(() => LoginUser(sl()));
  sl.registerLazySingleton(() => CheckAuthStatus(sl()));
  sl.registerLazySingleton<AuthRepository>(
      () => AuthRepositoryImpl(remoteDataSource: sl()));
  sl.registerLazySingleton<AuthRemoteDataSource>(
      () => AuthRemoteDataSourceImpl(dioClient: sl()));

  // ================================================================
  // FEATURE: CATALOG
  // ================================================================
  sl.registerFactory(() => CatalogBloc(
        getAllProducts: sl(),
        createProduct: sl(),
        updateProduct: sl(),
      ));

  sl.registerLazySingleton(() => GetAllProducts(sl()));
  sl.registerLazySingleton(() => CreateProduct(sl()));
  sl.registerLazySingleton(() => UpdateProduct(sl()));
  sl.registerLazySingleton<CatalogRepository>(
      () => CatalogRepositoryImpl(remoteDataSource: sl()));
  sl.registerLazySingleton<CatalogRemoteDataSource>(
      () => CatalogRemoteDataSourceImpl(dioClient: sl()));

  // ================================================================
  // FEATURE: ORDERS
  // ================================================================
  sl.registerFactory(() => OrderBloc(
        getOrdersHistory: sl(),
        getCurrentDraft: sl(),
        confirmOrder: sl(),
        addItemToDraft: sl(),
        updateOrderItem: sl(),
        deleteOrderItem: sl(),
      ));

  sl.registerLazySingleton(() => GetOrdersHistory(sl()));
  sl.registerLazySingleton(() => GetCurrentDraft(sl()));
  sl.registerLazySingleton(() => ConfirmOrder(sl()));
  sl.registerLazySingleton(() => AddItemToDraft(sl()));
  sl.registerLazySingleton(() => UpdateOrderItem(sl()));
  sl.registerLazySingleton(() => DeleteOrderItem(sl()));
  sl.registerLazySingleton<OrderRepository>(
      () => OrderRepositoryImpl(remoteDataSource: sl()));
  sl.registerLazySingleton<OrderRemoteDataSource>(
      () => OrderRemoteDataSourceImpl(dioClient: sl()));

  // ================================================================
  // FEATURE: PRODUCTION CONTROL
  // ================================================================
  
  // 1. BLOC DEL DASHBOARD (Mantenemos tus UseCases)
  sl.registerFactory(() => ProductionControlBloc(
        getProductionQueue: sl(),
        startProduction: sl(),
        finishProduction: sl(),
      ));

  // 2. BLOC DE EJECUCIÓN (NUEVO - Usa repositorio directo por ahora)
  sl.registerFactory(() => ProductionExecutionBloc(
        getTrackingByOrder: sl(),
        controlTime: sl(),
        assignWorkers: sl(),
        getWorkers: sl(),
  ));

  // 3. BLOC DE JERARQUIA
  sl.registerFactory(
    () => ProductionHierarchyBloc(getProductionHierarchyUseCase: sl()),
  );

  sl.registerLazySingleton(() => GetTrackingByOrder(sl()));
  sl.registerLazySingleton(() => ControlTime(sl()));
  sl.registerLazySingleton(() => AssignWorkers(sl()));

  // 3. USE CASES (Solo los del Dashboard)
  sl.registerLazySingleton(() => GetProductionQueue(sl()));
  sl.registerLazySingleton(() => StartProduction(sl()));
  sl.registerLazySingleton(() => FinishProduction(sl()));
  sl.registerLazySingleton(() => GetWorkers(sl()));
  sl.registerLazySingleton(() => GetProductionHierarchyUseCase(sl()));

  // 4. REPOSITORY & DATASOURCE (Compartidos por ambos Blocs)
  sl.registerLazySingleton<ProductionControlRepository>(
      () => ProductionControlRepositoryImpl(remoteDataSource: sl()));
  
  sl.registerLazySingleton<ProductionControlRemoteDataSource>(
      () => ProductionControlRemoteDataSourceImpl(dioClient: sl()));
}
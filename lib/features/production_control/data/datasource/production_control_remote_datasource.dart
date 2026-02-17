import 'package:controlhh/core/networks/dio_client.dart';
import 'package:controlhh/features/production_control/data/models/production_tracking_model.dart';
import 'package:controlhh/features/production_control/data/models/stage_model.dart';
import 'package:controlhh/features/production_control/data/models/worker_model.dart';
import 'package:dio/dio.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../order/data/models/order_model.dart';

abstract class ProductionControlRemoteDataSource {
  Future<List<OrderModel>> getProductionQueue();
  Future<void> startProduction(int orderId, String batchCode);
  Future<void> finishProduction(int orderId);
  Future<ProductionTrackingModel> getTrackingByOrder(int orderId);
  Future<ProductionTrackingModel> controlTime(int trackingId, String event);
  Future<void> assignWorkers(int trackingId, List<int> workerIds);
  Future<List<WorkerModel>> getWorkers();
  Future<List<StageModel>> getProductionHierarchy();
}

class ProductionControlRemoteDataSourceImpl
    implements ProductionControlRemoteDataSource {
  final DioClient dioClient;

  ProductionControlRemoteDataSourceImpl({required this.dioClient});

  @override
  Future<List<OrderModel>> getProductionQueue() async {
    try {
      final response = await dioClient.get(
        '/ordenes/',
        queryParameters: {'estado__in': 'PROCESADA,EN_PRODUCCION'},
      );

      if (response.statusCode == 200) {
        final List<dynamic> data =
            response.data is List
                ? response.data
                : response.data['results'] ?? [];
        return data.map((json) => OrderModel.fromJson(json)).toList();
      } else {
        throw ServerException('Error al obtener cola de producción');
      }
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<void> startProduction(int itemId, String batchCode) async {
    try {
      // Volvemos a enviar solo lo necesario
      await dioClient.post(
        '/seguimiento-produccion/iniciar-produccion/',
        data: {'item_orden': itemId, 'lote': batchCode},
      );
    } on DioException catch (e) {
      throw ServerException(e.response?.data.toString() ?? 'Error al iniciar');
    }
  }

  @override
  Future<void> finishProduction(int orderId) async {
    try {
      final response = await dioClient.get(
        '/seguimiento-produccion/',
        queryParameters: {'orden': orderId, 'estado_ne': 'COMPLETADO'},
      );

      if (response.data is List && response.data.isNotEmpty) {
        final trackingId = response.data[0]['id'];

        // 2. Cerramos ese seguimiento con PATCH
        await dioClient.patch(
          '/seguimiento-produccion/$trackingId/',
          data: {
            'estado': 'TERMINADO',
            'fecha_fin': DateTime.now().toIso8601String(),
          },
        );
      }
    } catch (e) {
      print("❌ Error al Finalizar: $e");
      throw ServerException('Error al finalizar producción');
    }
  }

  // 1. Obtener el Seguimiento Activo por ID de Orden
  // @override
  // Future<ProductionTrackingModel> getTrackingByOrder(int orderId) async {
  //   try {
  //     final response = await dioClient.get(
  //       '/seguimiento-produccion/',
  //       queryParameters: {
  //         'orden': orderId,
  //         'estado__in': 'PENDIENTE,EN_PROGRESO,PAUSADO',
  //       },
  //     );

  //     if ((response.data as List).isEmpty) {
  //       throw ServerException('No hay seguimiento activo para esta orden.');
  //     }

  //     return ProductionTrackingModel.fromJson(response.data[0]);
  //   } catch (e) {
  //     throw ServerException(e.toString());
  //   }
  // }

  @override
  Future<ProductionTrackingModel> getTrackingByOrder(int orderId) async {
    final response = await dioClient.get(
      '/seguimiento-produccion/',
      queryParameters: {
        'orden': orderId,
        'estado__in': 'PENDIENTE,EN_PROGRESO,PAUSADO',
      },
    );

    // Verificamos si es lista o si viene dentro de 'results' (Paginación)
    final dynamic responseData = response.data;
    List<dynamic> dataList = [];

    if (responseData is List) {
      dataList = responseData;
    } else if (responseData is Map && responseData.containsKey('results')) {
      dataList = responseData['results'];
    }

    if (dataList.isNotEmpty) {
      return ProductionTrackingModel.fromJson(dataList.first);
    } else {
      throw ServerException("No se encontró seguimiento para esta orden");
    }
  }

  // 2. Controlar Tiempo (Inicio, Pausa, Fin)
  @override
  Future<ProductionTrackingModel> controlTime(
    int trackingId,
    String event,
  ) async {
    try {
      final response = await dioClient.post(
        '/seguimiento-produccion/$trackingId/control-tiempo/',
        data: {
          "evento":
              event.toUpperCase(), // Aquí enviamos 'INICIO', 'PAUSA', etc.
        },
      );
      // El backend responde con el objeto SeguimientoProduccion actualizado
      return ProductionTrackingModel.fromJson(response.data);
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  // 3. Asignar Trabajadores
  @override
  Future<void> assignWorkers(int trackingId, List<int> workerIds) async {
    try {
      await dioClient.post(
        '/seguimiento-produccion/$trackingId/asignar-trabajadores/',
        data: {'trabajadores_ids': workerIds},
      );
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<List<WorkerModel>> getWorkers() async {
    try {
      final response = await dioClient.get('/trabajadores/');

      final List<dynamic> data = response.data;

      return data.map((json) => WorkerModel.fromJson(json)).toList();
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<List<StageModel>> getProductionHierarchy() async {
    try {
      final response = await dioClient.get('/jerarquia-produccion/');

      if (response.statusCode == 200) {
        final dataRaw = response.data;
        List<dynamic> dataList = [];

        // 1. Validamos cómo viene la data para no fallar nunca
        if (dataRaw is List) {
          dataList = dataRaw; // Viene como lista normal [...]
        } else if (dataRaw is Map<String, dynamic>) {
          if (dataRaw.containsKey('results')) {
            dataList = dataRaw['results']; // Viene con paginación de Django
          } else {
            dataList = [dataRaw]; // Viene como un solo objeto {...} (Tu caso actual)
          }
        }
            
        return dataList.map((json) => StageModel.fromJson(json)).toList();
      } else {
        throw ServerException('Error al obtener la jerarquía');
      }
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
}

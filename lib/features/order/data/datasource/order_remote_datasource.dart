import 'package:controlhh/core/networks/dio_client.dart';
import 'package:dio/dio.dart';
import '../../../../core/errors/exceptions.dart';
import '../models/order_model.dart';

abstract class OrderRemoteDataSource {
  Future<List<OrderModel>> getOrdersHistory();
  Future<OrderModel?> getCurrentDraft();
  Future<void> addItemToDraft(int productId, int quantity);
  Future<void> confirmOrder(int orderId);
  Future<void> updateOrderItem(int itemId, int quantity);
  Future<void> deleteOrderItem(int itemId);
}

class OrderRemoteDataSourceImpl implements OrderRemoteDataSource {
  final DioClient dioClient;

  OrderRemoteDataSourceImpl({required this.dioClient});

  @override
  Future<List<OrderModel>> getOrdersHistory() async {
    try {
      final response = await dioClient.get('/ordenes/');

      if (response.statusCode == 200) {
        final List<dynamic> data =
            response.data is List
                ? response.data
                : response.data['results'] ?? [];
        return data.map((json) => OrderModel.fromJson(json)).toList();
      } else {
        throw ServerException('Error al obtener historial');
      }
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<OrderModel?> getCurrentDraft() async {
    try {
      final response = await dioClient.get('/carrito/ver/');

      if (response.statusCode == 200) {
        return OrderModel.fromJson(response.data);
      } else if (response.statusCode == 404) {
        return null;
      } else {
        throw ServerException('Error al ver el carrito');
      }
    } catch (e) {
      return null;
    }
  }

  @override
  Future<void> addItemToDraft(int productId, int quantity) async {
    try {
      await dioClient.post(
        '/carrito/agregar/',
        data: {'producto_id': productId, 'cantidad': quantity},
      );
    } on DioException catch (e) {
      print("Error Backend Agregar: ${e.response?.data}");
      throw ServerException(
        e.response?.data.toString() ?? 'Error al agregar ítem',
      );
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<void> confirmOrder(int orderId) async {
    try {
      await dioClient.post('/carrito/procesar/', data: {'orden_id': orderId});
    } on DioException catch (e) {
      print("❌ ERROR BACKEND CONFIRMAR: ${e.response?.data}");
      print("Status Code: ${e.response?.statusCode}");

      throw ServerException(
        e.response?.data.toString() ?? 'Error al procesar el pedido',
      );
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<void> updateOrderItem(int itemId, int quantity) async {
    try {
      await dioClient.patch(
        '/carrito/$itemId/actualizar/',
        data: {'cantidad': quantity},
      );
    } catch (e) {
      throw ServerException('Error al actualizar cantidad');
    }
  }

  @override
  Future<void> deleteOrderItem(int itemId) async {
    try {
      await dioClient.delete('/carrito/$itemId/eliminar/');
    } catch (e) {
      throw ServerException('Error al eliminar ítem');
    }
  }
}

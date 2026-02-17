// Importamos dartz pero OCULTAMOS su clase Order para que no choque con la nuestra
import 'package:controlhh/features/order/domain/entities/order.dart';
import 'package:dartz/dartz.dart' hide Order; 
import '../../../../core/errors/failures.dart';

abstract class OrderRepository {

  Future<Either<Failure, List<Order>>> getOrdersHistory();
  Future<Either<Failure, Order?>> getCurrentDraft();
  Future<Either<Failure, void>> addItemToDraft(int productId, int quantity);
  Future<Either<Failure, void>> confirmOrder(int orderId);
  Future<Either<Failure, void>> updateOrderItem(int itemId, int quantity);
  Future<Either<Failure, void>> deleteOrderItem(int itemId);
}
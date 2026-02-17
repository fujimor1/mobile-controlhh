import 'package:controlhh/features/production_control/domain/entities/production_tracking.dart';
import 'package:controlhh/features/production_control/domain/entities/stage.dart';
import 'package:controlhh/features/production_control/domain/entities/worker.dart';
import 'package:dartz/dartz.dart' hide Order;
import '../../../../core/errors/failures.dart';
import '../../../order/domain/entities/order.dart';

abstract class ProductionControlRepository {
  Future<Either<Failure, List<Order>>> getProductionQueue();
  // Future<Either<Failure, void>> startProduction(int orderId, String batchCode);
  Future<Either<Failure, void>> startProduction(int itemId, String batchCode);
  Future<Either<Failure, void>> finishProduction(int orderId);
  Future<Either<Failure, ProductionTracking>> getTrackingByOrder(int orderId);
  Future<Either<Failure, ProductionTracking>> controlTime(int trackingId, String event);
  Future<Either<Failure, void>> assignWorkers(int trackingId, List<int> workerIds);
  Future<Either<Failure, List<Worker>>> getWorkers();
  Future<Either<Failure, List<Stage>>> getProductionHierarchy();
}

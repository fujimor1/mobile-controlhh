import 'package:controlhh/features/production_control/data/datasource/production_control_remote_datasource.dart';
import 'package:controlhh/features/production_control/data/repositories/production_control_repository.dart';
import 'package:controlhh/features/production_control/domain/entities/production_tracking.dart';
import 'package:controlhh/features/production_control/domain/entities/stage.dart';
import 'package:controlhh/features/production_control/domain/entities/worker.dart';
import 'package:dartz/dartz.dart' hide Order;
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../../order/domain/entities/order.dart';

class ProductionControlRepositoryImpl implements ProductionControlRepository {
  final ProductionControlRemoteDataSource remoteDataSource;

  ProductionControlRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<Order>>> getProductionQueue() async {
    try {
      final result = await remoteDataSource.getProductionQueue();
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> startProduction(
    int itemId,
    String batchCode,
  ) async {
    try {
      await remoteDataSource.startProduction(itemId, batchCode);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> finishProduction(int orderId) async {
    try {
      await remoteDataSource.finishProduction(orderId);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, ProductionTracking>> getTrackingByOrder(
    int orderId,
  ) async {
    try {
      final trackingModel = await remoteDataSource.getTrackingByOrder(orderId);
      return Right(
        trackingModel,
      ); // El modelo es una entidad, así que pasa directo
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure("Error inesperado al cargar seguimiento: $e"));
    }
  }

  @override
  Future<Either<Failure, ProductionTracking>> controlTime(
    int trackingId,
    String event,
  ) async {
    try {
      final updatedTracking = await remoteDataSource.controlTime(
        trackingId,
        event,
      );
      return Right(updatedTracking);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure("Error al controlar tiempo: $e"));
    }
  }

  @override
  Future<Either<Failure, void>> assignWorkers(
    int trackingId,
    List<int> workerIds,
  ) async {
    try {
      await remoteDataSource.assignWorkers(trackingId, workerIds);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure("Error al asignar trabajadores: $e"));
    }
  }

  @override
  Future<Either<Failure, List<Worker>>> getWorkers() async {
    try {
      final remoteWorkers = await remoteDataSource.getWorkers();

      return Right(remoteWorkers);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure("Error inesperado al cargar trabajadores: $e"));
    }
  }
  
  @override
  Future<Either<Failure, List<Stage>>> getProductionHierarchy() async {
    try {
      final hierarchyModels = await remoteDataSource.getProductionHierarchy();
      
      return Right(hierarchyModels);
      
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure("Error al cargar la jerarquía de producción: $e"));
    }
  }
}

import 'package:controlhh/features/production_control/data/repositories/production_control_repository.dart';
import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/production_tracking.dart';

class GetTrackingByOrder implements UseCase<ProductionTracking, int> {
  final ProductionControlRepository repository;

  GetTrackingByOrder(this.repository);

  @override
  Future<Either<Failure, ProductionTracking>> call(int orderId) async {
    return await repository.getTrackingByOrder(orderId);
  }
}
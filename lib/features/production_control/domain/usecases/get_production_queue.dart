import 'package:controlhh/features/production_control/data/repositories/production_control_repository.dart';
import 'package:dartz/dartz.dart' hide Order;
import '../../../../core/usecases/usecase.dart';
import '../../../../core/errors/failures.dart';
import '../../../order/domain/entities/order.dart';

class GetProductionQueue implements UseCase<List<Order>, NoParams> {
  final ProductionControlRepository repository;
  GetProductionQueue(this.repository);

  @override
  Future<Either<Failure, List<Order>>> call(NoParams params) async {
    return await repository.getProductionQueue();
  }
}
import 'package:controlhh/features/production_control/data/repositories/production_control_repository.dart';
import 'package:dartz/dartz.dart';
import '../../../../core/usecases/usecase.dart';
import '../../../../core/errors/failures.dart';

class FinishProduction implements UseCase<void, int> {
  final ProductionControlRepository repository;
  FinishProduction(this.repository);

  @override
  Future<Either<Failure, void>> call(int orderId) async {
    return await repository.finishProduction(orderId);
  }
}
import 'package:controlhh/features/production_control/data/repositories/production_control_repository.dart';
import 'package:dartz/dartz.dart';
import '../../../../core/usecases/usecase.dart';
import '../../../../core/errors/failures.dart';

class StartProductionParams {
  final int itemId;
  final String batchCode;
  StartProductionParams({required this.itemId, required this.batchCode});
}

class StartProduction implements UseCase<void, StartProductionParams> {
  final ProductionControlRepository repository;
  StartProduction(this.repository);

  @override
  Future<Either<Failure, void>> call(StartProductionParams params) async {
    return await repository.startProduction(params.itemId, params.batchCode);
  }
}
import 'package:controlhh/features/production_control/data/repositories/production_control_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';

class AssignWorkers implements UseCase<void, AssignWorkersParams> {
  final ProductionControlRepository repository;

  AssignWorkers(this.repository);

  @override
  Future<Either<Failure, void>> call(AssignWorkersParams params) async {
    return await repository.assignWorkers(params.trackingId, params.workerIds);
  }
}

class AssignWorkersParams extends Equatable {
  final int trackingId;
  final List<int> workerIds;

  const AssignWorkersParams({required this.trackingId, required this.workerIds});

  @override
  List<Object> get props => [trackingId, workerIds];
}
// lib/features/production_control/domain/usecases/get_workers.dart
import 'package:controlhh/features/production_control/data/repositories/production_control_repository.dart';
import 'package:controlhh/features/production_control/domain/entities/worker.dart';
import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';

class GetWorkers implements UseCase<List<Worker>, NoParams> {
  final ProductionControlRepository repository;

  GetWorkers(this.repository);

  @override
  Future<Either<Failure, List<Worker>>> call(NoParams params) async {
    return await repository.getWorkers();
  }
}
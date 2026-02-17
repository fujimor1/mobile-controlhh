import 'package:controlhh/features/production_control/data/repositories/production_control_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/production_tracking.dart';

class ControlTime implements UseCase<ProductionTracking, ControlTimeParams> {
  final ProductionControlRepository repository;

  ControlTime(this.repository);

  @override
  Future<Either<Failure, ProductionTracking>> call(ControlTimeParams params) async {
    return await repository.controlTime(params.trackingId, params.event);
  }
}

class ControlTimeParams extends Equatable {
  final int trackingId;
  final String event;

  const ControlTimeParams({required this.trackingId, required this.event});

  @override
  List<Object> get props => [trackingId, event];
}
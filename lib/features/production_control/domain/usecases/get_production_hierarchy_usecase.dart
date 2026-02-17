import 'package:controlhh/features/production_control/data/repositories/production_control_repository.dart';
import 'package:dartz/dartz.dart';
// Ajusta estas rutas según la estructura exacta de tus carpetas core y domain
import '../../../../core/errors/failures.dart'; 
import '../entities/stage.dart';

class GetProductionHierarchyUseCase {
  final ProductionControlRepository repository;

  GetProductionHierarchyUseCase(this.repository);

  Future<Either<Failure, List<Stage>>> call() async {
    return await repository.getProductionHierarchy();
  }
}
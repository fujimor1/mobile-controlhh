import 'package:controlhh/features/order/data/repositories/order_repository.dart';
import 'package:dartz/dartz.dart' hide Order;
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/order.dart';

class GetCurrentDraft implements UseCase<Order?, NoParams> {
  final OrderRepository repository;

  GetCurrentDraft(this.repository);

  @override
  Future<Either<Failure, Order?>> call(NoParams params) async {
    return await repository.getCurrentDraft();
  }
}
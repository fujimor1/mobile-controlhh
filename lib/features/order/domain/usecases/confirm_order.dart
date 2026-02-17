import 'package:controlhh/features/order/data/repositories/order_repository.dart';
import 'package:dartz/dartz.dart' hide Order;
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';

class ConfirmOrder implements UseCase<void, int> {
  final OrderRepository repository;

  ConfirmOrder(this.repository);

  @override
  Future<Either<Failure, void>> call(int orderId) async {
    return await repository.confirmOrder(orderId);
  }
}
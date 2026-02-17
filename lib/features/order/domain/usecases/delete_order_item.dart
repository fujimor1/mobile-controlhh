import 'package:controlhh/features/order/data/repositories/order_repository.dart';
import 'package:dartz/dartz.dart' hide Order;
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';

class DeleteOrderItem implements UseCase<void, int> {
  final OrderRepository repository;

  DeleteOrderItem(this.repository);

  @override
  Future<Either<Failure, void>> call(int itemId) async {
    return await repository.deleteOrderItem(itemId);
  }
}
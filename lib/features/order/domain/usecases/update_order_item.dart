import 'package:controlhh/features/order/data/repositories/order_repository.dart';
import 'package:dartz/dartz.dart' hide Order;
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';

class UpdateItemParams {
  final int itemId;
  final int quantity;
  UpdateItemParams({required this.itemId, required this.quantity});
}

class UpdateOrderItem implements UseCase<void, UpdateItemParams> {
  final OrderRepository repository;

  UpdateOrderItem(this.repository);

  @override
  Future<Either<Failure, void>> call(UpdateItemParams params) async {
    return await repository.updateOrderItem(params.itemId, params.quantity);
  }
}
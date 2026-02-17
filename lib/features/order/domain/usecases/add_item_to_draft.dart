import 'package:controlhh/features/order/data/repositories/order_repository.dart';
import 'package:dartz/dartz.dart' hide Order;
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';

class AddItemParams {
  final int productId;
  final int quantity;
  AddItemParams({required this.productId, required this.quantity});
}

class AddItemToDraft implements UseCase<void, AddItemParams> {
  final OrderRepository repository;

  AddItemToDraft(this.repository);

  @override
  Future<Either<Failure, void>> call(AddItemParams params) async {
    return await repository.addItemToDraft(params.productId, params.quantity);
  }
}
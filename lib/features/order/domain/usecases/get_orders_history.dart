import 'package:controlhh/features/order/data/repositories/order_repository.dart';
import 'package:dartz/dartz.dart' hide Order;
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/order.dart';

class GetOrdersHistory implements UseCase<List<Order>, NoParams> {
  final OrderRepository repository;

  GetOrdersHistory(this.repository);

  @override
  Future<Either<Failure, List<Order>>> call(NoParams params) async {
    return await repository.getOrdersHistory();
  }
}
import 'package:controlhh/features/auth/data/repositories/auth_repository.dart';
import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/user.dart';

class CheckAuthStatus implements UseCase<User, NoParams> {
  final AuthRepository repository;

  CheckAuthStatus(this.repository);

  @override
  Future<Either<Failure, User>> call(NoParams params) async {
    return await repository.checkAuthStatus();
  }
}
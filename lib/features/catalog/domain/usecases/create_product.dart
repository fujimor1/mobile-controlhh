import 'package:controlhh/features/catalog/data/repositories/catalog_repository.dart';
import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/product.dart';

class CreateProduct implements UseCase<Product, Product> {
  final CatalogRepository repository;
  CreateProduct(this.repository);

  @override
  Future<Either<Failure, Product>> call(Product params) async {
    return await repository.createProduct(params);
  }
}
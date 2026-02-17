// Igual al anterior, cambiando nombre de clase y método
import 'package:controlhh/core/errors/failures.dart';
import 'package:controlhh/core/usecases/usecase.dart';
import 'package:controlhh/features/catalog/data/repositories/catalog_repository.dart';
import 'package:controlhh/features/catalog/domain/entities/product.dart';
import 'package:dartz/dartz.dart';

class UpdateProduct implements UseCase<Product, Product> {
  final CatalogRepository repository;
  UpdateProduct(this.repository);

  @override
  Future<Either<Failure, Product>> call(Product params) async {
    return await repository.updateProduct(params);
  }
}
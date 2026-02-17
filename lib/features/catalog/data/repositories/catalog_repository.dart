import 'package:controlhh/features/catalog/domain/entities/product.dart';
import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';

abstract class CatalogRepository {
  Future<Either<Failure, List<Product>>> getProducts();
  Future<Either<Failure, Product>> getProductById(int id);
  Future<Either<Failure, Product>> createProduct(Product product);
  Future<Either<Failure, Product>> updateProduct(Product product);

}
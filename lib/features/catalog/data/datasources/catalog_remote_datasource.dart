import 'package:controlhh/core/networks/dio_client.dart';
import 'package:dio/dio.dart';

import '../../../../core/constants/api_constants.dart';
import '../../../../core/errors/exceptions.dart';
import '../models/product_model.dart';

abstract class CatalogRemoteDataSource {
  Future<List<ProductModel>> getProducts();
  Future<ProductModel> getProductById(int id);
  Future<ProductModel> createProduct(ProductModel product);
  Future<ProductModel> updateProduct(ProductModel product);
}

class CatalogRemoteDataSourceImpl implements CatalogRemoteDataSource {
  final DioClient dioClient;

  CatalogRemoteDataSourceImpl({required this.dioClient});

  @override
  Future<List<ProductModel>> getProducts() async {
    try {
      final response = await dioClient.get(ApiConstants.products);

      if (response.statusCode == 200) {
        final List<dynamic> data = response.data is List 
            ? response.data 
            : response.data['results'];

        return data.map((json) => ProductModel.fromJson(json)).toList();
      } else {
        throw ServerException('Error al cargar productos');
      }
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<ProductModel> getProductById(int id) async {
    try {
      final response = await dioClient.get('${ApiConstants.products}$id/');
      
      if (response.statusCode == 200) {
        return ProductModel.fromJson(response.data);
      } else {
        throw ServerException('Producto no encontrado');
      }
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<ProductModel> createProduct(ProductModel product) async {
    try {
      // Endpoint: /productos/
      // Enviamos el JSON (asegúrate que ProductModel.toJson use las llaves en español)
      final response = await dioClient.post(
        ApiConstants.products, 
        data: product.toJson(),
      );

      if (response.statusCode == 201) { // 201 Created
        return ProductModel.fromJson(response.data);
      } else {
        throw ServerException('Error al crear el producto');
      }
    } on DioException catch (e) {
      // Manejo específico si el backend dice "Código ya existe", etc.
      throw ServerException(e.response?.data.toString() ?? e.message ?? 'Error de conexión');
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<ProductModel> updateProduct(ProductModel product) async {
    try {
      // Endpoint: /productos/{id}/
      // Importante: Django suele requerir el slash '/' al final
      final url = '${ApiConstants.products}${product.id}/';
      
      final response = await dioClient.put(
        url,
        data: product.toJson(),
      );

      if (response.statusCode == 200) { // 200 OK
        return ProductModel.fromJson(response.data);
      } else {
        throw ServerException('Error al actualizar el producto');
      }
    } on DioException catch (e) {
      throw ServerException(e.response?.data.toString() ?? e.message ?? 'Error de conexión');
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

}
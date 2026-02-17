import 'package:controlhh/features/catalog/domain/usecases/create_product.dart';
import 'package:controlhh/features/catalog/domain/usecases/update_product.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/usecases/usecase.dart';
import '../../domain/entities/product.dart';
import '../../domain/usecases/get_all_products.dart';

part 'catalog_event.dart';
part 'catalog_state.dart';

class CatalogBloc extends Bloc<CatalogEvent, CatalogState> {
  final GetAllProducts getAllProducts;
  final CreateProduct createProduct;
  final UpdateProduct updateProduct;

  CatalogBloc({
    required this.getAllProducts,
    required this.createProduct,
    required this.updateProduct 
  }) : super(const CatalogState()) {
    
    on<CatalogLoadProducts>(_onLoadProducts);
    on<CatalogRefreshProducts>(_onLoadProducts);
    on<CatalogSaveProduct>(_onSaveProduct);
  }

  Future<void> _onLoadProducts(CatalogEvent event, Emitter<CatalogState> emit) async {
    emit(state.copyWith(status: CatalogStatus.loading));

    final result = await getAllProducts(const NoParams());
    result.fold(
      (failure) {
        emit(state.copyWith(
          status: CatalogStatus.failure,
          errorMessage: failure.message,
        ));
      },
      (products) {
        emit(state.copyWith(
          status: CatalogStatus.success,
          products: products,
          filteredProducts: products,
          errorMessage: null,
        ));
      },
    );
  }

  Future<void> _onSaveProduct(CatalogSaveProduct event, Emitter<CatalogState> emit) async {
    emit(state.copyWith(status: CatalogStatus.formSubmitting));

    final result = event.isEditing
        ? await updateProduct(event.product)
        : await createProduct(event.product);

    result.fold(
      (failure) => emit(state.copyWith(
        status: CatalogStatus.failure, 
        errorMessage: failure.message
      )),
      (product) {
        // Éxito: Emitimos formSuccess y luego recargamos la lista automáticamente
        emit(state.copyWith(status: CatalogStatus.formSuccess));
        add(CatalogRefreshProducts()); 
      },
    );
  }
}
part of 'catalog_bloc.dart';

enum CatalogStatus { initial, loading, success, failure, formSubmitting, formSuccess}

class CatalogState extends Equatable {
  final CatalogStatus status;
  final List<Product> products;      // La lista completa
  final List<Product> filteredProducts; // Para búsquedas (opcional)
  final String? errorMessage;

  const CatalogState({
    this.status = CatalogStatus.initial,
    this.products = const [],
    this.filteredProducts = const [],
    this.errorMessage,
  });

  // CopyWith: Para actualizar solo una parte del estado
  CatalogState copyWith({
    CatalogStatus? status,
    List<Product>? products,
    List<Product>? filteredProducts,
    String? errorMessage,
  }) {
    return CatalogState(
      status: status ?? this.status,
      products: products ?? this.products,
      filteredProducts: filteredProducts ?? this.filteredProducts,
      errorMessage: errorMessage, // Si es null, se limpia el error anterior
    );
  }

  @override
  List<Object?> get props => [status, products, filteredProducts, errorMessage];
}
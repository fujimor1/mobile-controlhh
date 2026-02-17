part of 'catalog_bloc.dart';

sealed class CatalogEvent extends Equatable {
  const CatalogEvent();

  @override
  List<Object> get props => [];
}

// 1. Cargar la lista inicial (al entrar a la pantalla)
class CatalogLoadProducts extends CatalogEvent {}

// 2. Refrescar la lista (Pull-to-refresh)
class CatalogRefreshProducts extends CatalogEvent {}

// 3. Buscar producto (Opcional, para la barra de búsqueda)
class CatalogSearchProduct extends CatalogEvent {
  final String query;
  const CatalogSearchProduct(this.query);

  @override
  List<Object> get props => [query];
}

class CatalogSaveProduct extends CatalogEvent {
  final Product product;
  final bool isEditing; // Para saber si llamamos a create o update

  const CatalogSaveProduct({required this.product, required this.isEditing});
  
  @override
  List<Object> get props => [product, isEditing];
}
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../config/theme/app_colors.dart';
import '../../domain/entities/product.dart';
import '../bloc/catalog_bloc.dart';

class ProductFormView extends StatefulWidget {
  final String? productId; // Si es null, es CREAR. Si tiene valor, es EDITAR.

  const ProductFormView({super.key, this.productId});

  @override
  State<ProductFormView> createState() => _ProductFormViewState();
}

class _ProductFormViewState extends State<ProductFormView> {
  final _formKey = GlobalKey<FormState>();
  
  // Controladores
  final _nameCtrl = TextEditingController();
  final _codeCtrl = TextEditingController();
  final _lineCtrl = TextEditingController();
  final _presCtrl = TextEditingController();

  bool _isEditing = false;
  int _editingId = 0;

  @override
  void initState() {
    super.initState();
    if (widget.productId != null) {
      _isEditing = true;
      _loadProductData();
    }
  }

  void _loadProductData() {
    // Buscamos el producto en el BLoC (ya cargado en memoria)
    final state = context.read<CatalogBloc>().state;
    final idParsed = int.tryParse(widget.productId!);
    
    try {
      final product = state.products.firstWhere((p) => p.id == idParsed);
      _editingId = product.id;
      _nameCtrl.text = product.name;
      _codeCtrl.text = product.code;
      _lineCtrl.text = product.line;
      _presCtrl.text = product.presentation;
    } catch (e) {
      // Si no lo encuentra, mejor salir
      context.pop(); 
    }
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _codeCtrl.dispose();
    _lineCtrl.dispose();
    _presCtrl.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      final product = Product(
        id: _isEditing ? _editingId : 0, // ID 0 si es nuevo (Django lo ignora al crear)
        name: _nameCtrl.text.trim(),
        code: _codeCtrl.text.trim(),
        line: _lineCtrl.text.trim(),
        presentation: _presCtrl.text.trim(),
      );

      // Enviamos el evento al BLoC
      context.read<CatalogBloc>().add(
        CatalogSaveProduct(product: product, isEditing: _isEditing)
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    // BlocListener escucha cambios de estado (Éxito o Error)
    return BlocListener<CatalogBloc, CatalogState>(
      listener: (context, state) {
        if (state.status == CatalogStatus.formSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Producto guardado correctamente')),
          );
          context.pop(); // Volver atrás
        } else if (state.status == CatalogStatus.failure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Error: ${state.errorMessage}'),
              backgroundColor: AppColors.error,
            ),
          );
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(_isEditing ? 'Editar Producto' : 'Nuevo Producto'),
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                // 1. Nombre
                TextFormField(
                  controller: _nameCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Nombre del Producto',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.label_outline),
                  ),
                  validator: (value) => value!.isEmpty ? 'Campo requerido' : null,
                ),
                const SizedBox(height: 16),

                // 2. Código
                TextFormField(
                  controller: _codeCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Código (Ej: PAR-500)',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.qr_code),
                  ),
                  validator: (value) => value!.isEmpty ? 'Campo requerido' : null,
                ),
                const SizedBox(height: 16),

                // 3. Línea (Podría ser un Dropdown más adelante)
                TextFormField(
                  controller: _lineCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Línea (Ej: Tableteado)',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.category_outlined),
                  ),
                  validator: (value) => value!.isEmpty ? 'Campo requerido' : null,
                ),
                const SizedBox(height: 16),

                // 4. Presentación
                TextFormField(
                  controller: _presCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Presentación (Ej: Caja x 100)',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.view_in_ar),
                  ),
                ),
                const SizedBox(height: 32),

                // 5. Botón de Guardar
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: BlocBuilder<CatalogBloc, CatalogState>(
                    builder: (context, state) {
                      if (state.status == CatalogStatus.formSubmitting) {
                        return const ElevatedButton(
                          onPressed: null,
                          child: CircularProgressIndicator(),
                        );
                      }
                      
                      return FilledButton.icon(
                        onPressed: _submitForm,
                        icon: const Icon(Icons.save),
                        label: const Text('GUARDAR PRODUCTO'),
                        style: FilledButton.styleFrom(
                          backgroundColor: AppColors.primary,
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../config/theme/app_colors.dart'; // Asegúrate de que la ruta sea correcta

class WorkerFormView extends StatelessWidget {
  final String? workerId;

  const WorkerFormView({super.key, this.workerId});

  @override
  Widget build(BuildContext context) {
    final bool isEditing = workerId != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Editar Trabajador' : 'Nuevo Trabajador'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Datos Personales', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 16),
            
            // Nombre y Apellido
            TextFormField(
              decoration: const InputDecoration(labelText: 'Nombres', prefixIcon: Icon(Icons.person)),
            ),
            const SizedBox(height: 16),
            TextFormField(
              decoration: const InputDecoration(labelText: 'Apellidos'),
            ),
            const SizedBox(height: 24),

            Text('Información Laboral', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 16),

            // Código y Rol
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    decoration: const InputDecoration(labelText: 'Código / DNI', prefixIcon: Icon(Icons.badge)),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: DropdownButtonFormField<String>(
                    decoration: const InputDecoration(labelText: 'Rol'),
                    items: const [
                      DropdownMenuItem(value: 'operario', child: Text('Operario')),
                      DropdownMenuItem(value: 'jefe', child: Text('Jefe de Planta')),
                      DropdownMenuItem(value: 'admin', child: Text('Administrador')),
                    ],
                    onChanged: (v) {},
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Tipo de Contrato (Planilla vs Tercero)
            DropdownButtonFormField<String>(
              decoration: const InputDecoration(labelText: 'Tipo de Contrato'),
              items: const [
                DropdownMenuItem(value: 'planilla', child: Text('Planilla (Interno)')),
                DropdownMenuItem(value: 'tercero', child: Text('Tercero (Externo)')),
              ],
              onChanged: (v) {},
            ),
            
            const SizedBox(height: 32),

            // Botón Guardar
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  // Simulación de guardado
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Trabajador guardado exitosamente')),
                  );
                  context.pop(); // Regresar al directorio
                },
                icon: const Icon(Icons.save),
                label: Text(isEditing ? 'ACTUALIZAR FICHA' : 'REGISTRAR TRABAJADOR'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
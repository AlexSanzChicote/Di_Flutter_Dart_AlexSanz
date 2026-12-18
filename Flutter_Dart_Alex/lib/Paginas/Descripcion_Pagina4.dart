import 'package:flutter/material.dart';
import '../main.dart';
import '../Widgets/boton_rojo.dart';
import '../Widgets/entrenamiento.dart';

/// Cuarta pantalla: detalle del entrenamiento y resumen.
class Descripcion_Pagina4 extends StatelessWidget {
  /// Entrenamiento seleccionado.
  final Entrenamiento entrenamiento;

  /// Total de entrenamientos en la lista.
  final int total;

  /// Cantidad de entrenamientos completados.
  final int completados;

  /// Acción para abrir el formulario de edición.
  final VoidCallback alEditar;

  /// Crea [Descripcion_Pagina4].
  /// @param key clave opcional del widget.
  /// @param entrenamiento entrenamiento a mostrar.
  /// @param total total de entrenamientos.
  /// @param completados entrenamientos completados.
  /// @param alEditar acción para editar.
  /// @return widget [Descripcion_Pagina4].
  const Descripcion_Pagina4({
    super.key,
    required this.entrenamiento,
    required this.total,
    required this.completados,
    required this.alEditar,
  });

  /// Construye la pantalla de detalle y resumen.
  /// @param context contexto del árbol de widgets.
  /// @return [Scaffold] con la ficha y estadísticas.
  @override
  Widget build(BuildContext context) {
    int pendientes = total - completados;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: colorRojo,
        foregroundColor: Colors.white,
        title: Text('Detalle y Estadísticas'),
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              color: Colors.white,
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      entrenamiento.titulo,
                      style: TextStyle(
                        color: fondoOscuro,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Divider(),
                    Text(
                      'Categoría: ${entrenamiento.categoria}',
                      style: TextStyle(color: Colors.black87),
                    ),
                    SizedBox(height: 6),
                    Text(
                      'Duración: ${entrenamiento.minutos} minutos',
                      style: TextStyle(color: Colors.black87),
                    ),
                    SizedBox(height: 6),
                    Text(
                      'Intensidad: ${entrenamiento.altaIntensidad ? "Alta 🔥" : "Normal"}',
                      style: TextStyle(color: Colors.black87),
                    ),
                    SizedBox(height: 6),
                    Text(
                      'Estado: ${entrenamiento.completado ? "Completado" : "Pendiente"}',
                      style: TextStyle(color: Colors.black87),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),
            Text(
              'Resumen',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text('Total de entrenamientos: $total'),
            Text('Completados: $completados'),
            Text('Pendientes: $pendientes'),
            Spacer(),
            BotonRojo(texto: 'Editar Entrenamiento', alPulsar: alEditar),
          ],
        ),
      ),
    );
  }
}

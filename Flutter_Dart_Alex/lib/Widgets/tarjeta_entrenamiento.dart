import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../main.dart';
import 'entrenamiento.dart';

/// Tarjeta que muestra un entrenamiento en la lista principal.
class TarjetaEntrenamiento extends StatelessWidget {
  /// Entrenamiento que se muestra en la tarjeta.
  final Entrenamiento entrenamiento;

  /// Acción al tocar la tarjeta para ver su detalle.
  final VoidCallback alTocar;

  /// Acción al marcar o desmarcar como completado.
  final VoidCallback alCompletar;

  /// Acción al pulsar el botón de borrar.
  final VoidCallback alBorrar;

  /// Crea una [TarjetaEntrenamiento].
  /// @param key clave opcional del widget.
  /// @param entrenamiento datos del entrenamiento.
  /// @param alTocar acción al tocar la tarjeta.
  /// @param alCompletar acción al alternar completado.
  /// @param alBorrar acción al pulsar borrar.
  /// @return widget [TarjetaEntrenamiento].
  const TarjetaEntrenamiento({
    super.key,
    required this.entrenamiento,
    required this.alTocar,
    required this.alCompletar,
    required this.alBorrar,
  });

  /// Construye la tarjeta del entrenamiento.
  /// @param context contexto del árbol de widgets.
  /// @return [Card] con el [ListTile] del entrenamiento.
  @override
  Widget build(BuildContext context) {
    return Card(
      color: entrenamiento.completado ? Color(0xFFE5F5EA) : Colors.white,
      margin: EdgeInsets.only(bottom: 10),
      child: ListTile(
        onTap: alTocar,
        leading: IconButton(
          icon: Icon(
            entrenamiento.completado
                ? Icons.check_circle
                : Icons.circle_outlined,
            color: entrenamiento.completado ? Colors.green : Colors.black54,
          ),
          onPressed: () {
            HapticFeedback.selectionClick();
            alCompletar();
          },
        ),
        title: Text(
          entrenamiento.titulo,
          style: TextStyle(
            color: fondoOscuro,
            fontWeight: FontWeight.bold,
            decoration: entrenamiento.completado
                ? TextDecoration.lineThrough
                : null,
          ),
        ),
        subtitle: Text(
          '${entrenamiento.categoria} - ${entrenamiento.minutos} min ${entrenamiento.altaIntensidad ? "🔥" : ""}',
          style: TextStyle(color: Colors.black54),
        ),
        trailing: IconButton(
          icon: Icon(Icons.delete, color: colorRojo),
          onPressed: () {
            HapticFeedback.mediumImpact();
            alBorrar();
          },
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../main.dart';

/// Botón rojo reutilizable con vibración suave al pulsar.
class BotonRojo extends StatelessWidget {
  /// Texto que muestra el botón.
  final String texto;

  /// Función que se ejecuta al pulsar el botón.
  final VoidCallback alPulsar;

  /// Crea un [BotonRojo].
  /// @param key clave opcional del widget.
  /// @param texto etiqueta visible del botón.
  /// @param alPulsar callback ejecutado al pulsar.
  /// @return widget [BotonRojo].
  const BotonRojo({super.key, required this.texto, required this.alPulsar});

  /// Construye el botón con vibración háptica.
  /// @param context contexto del árbol de widgets.
  /// @return [SizedBox] con el [ElevatedButton].
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: colorRojo,
          foregroundColor: Colors.white,
        ),
        onPressed: () {
          HapticFeedback.lightImpact();
          alPulsar();
        },
        child: Text(texto),
      ),
    );
  }
}

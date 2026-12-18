import 'package:flutter/material.dart';
import 'Paginas/Home_Pagina1.dart';

/// Color de fondo oscuro principal de la aplicación.
/// @return instancia de [Color] con el tono oscuro base.
Color fondoOscuro = Color(0xFF121417);

/// Color rojo/coral principal usado en barras, acentos y botones.
/// @return instancia de [Color] corporativo.
Color colorRojo = Color(0xFFF25C54);

/// Color azul secundario para elementos informativos.
/// @return instancia de [Color] informativo.
Color colorInfo = Color(0xff3faaff);

/// Arranca la aplicación con el tema oscuro y la pantalla inicial.
/// @return nada (`void`).
void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: fondoOscuro,
        colorScheme: ColorScheme.dark(primary: colorRojo),
      ),
      home: Home_Pagina1(),
    ),
  );
}

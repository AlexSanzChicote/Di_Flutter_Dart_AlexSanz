import 'package:flutter/material.dart';
import '../main.dart';
import '../Widgets/boton_rojo.dart';
import 'Entrenamientos_Pagina2.dart';

/// Primera pantalla: bienvenida a la app.
class Home_Pagina1 extends StatelessWidget {
  /// Crea [Home_Pagina1].
  /// @param key clave opcional del widget.
  /// @return widget [Home_Pagina1].
  const Home_Pagina1({super.key});

  /// Construye la pantalla de bienvenida.
  /// @param context contexto del árbol de widgets.
  /// @return [Scaffold] con el contenido de inicio.
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.fitness_center, size: 60, color: fondoOscuro),
            ),
            SizedBox(height: 18),
            Text(
              'MybasixTraining',
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(
              'Aplicación de entrenamiento adaptada a cualquier nivel y edad.',
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 30),
            BotonRojo(
              texto: 'Entrar',
              alPulsar: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => Entrenamientos_Pagina2(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

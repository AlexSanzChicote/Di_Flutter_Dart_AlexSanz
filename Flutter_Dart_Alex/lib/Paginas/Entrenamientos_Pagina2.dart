import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../main.dart';
import '../Widgets/entrenamiento.dart';
import '../Widgets/tarjeta_entrenamiento.dart';
import 'CrearEjercicio_Pagina3.dart';
import 'Descripcion_Pagina4.dart';

/// Segunda pantalla: lista de entrenamientos.
class Entrenamientos_Pagina2 extends StatefulWidget {
  /// Crea [Entrenamientos_Pagina2].
  /// @param key clave opcional del widget.
  /// @return widget [Entrenamientos_Pagina2].
  const Entrenamientos_Pagina2({super.key});

  /// Crea el estado de [Entrenamientos_Pagina2].
  /// @return instancia de [_Entrenamientos_Pagina2State].
  @override
  State<Entrenamientos_Pagina2> createState() => _Entrenamientos_Pagina2State();
}

/// Estado de [Entrenamientos_Pagina2] con la lista y las acciones.
class _Entrenamientos_Pagina2State extends State<Entrenamientos_Pagina2> {
  /// Lista de entrenamientos guardados.
  List<Entrenamiento> entrenamientos = [
    Entrenamiento(
      titulo: 'Pecho y Espalda',
      categoria: 'Fuerza',
      minutos: 50,
      altaIntensidad: true,
    ),
    Entrenamiento(
      titulo: 'Brazos y Hombros',
      categoria: 'Hipertrofia',
      minutos: 45,
    ),
    Entrenamiento(titulo: 'Abdomen y Cardio', categoria: 'Cardio', minutos: 35),
  ];

  /// Muestra un mensaje rápido abajo en pantalla.
  /// @param texto mensaje a mostrar.
  /// @return nada (`void`).
  void mostrarAviso(String texto) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(texto), backgroundColor: colorRojo));
  }

  /// Abre [CrearEjercicio_Pagina3] para crear o editar un entrenamiento y guarda el resultado.
  /// @param actual entrenamiento a editar o null para crear uno nuevo.
  /// @param posicion índice en la lista si se edita.
  /// @return nada (`void`).
  void abrirFormulario({Entrenamiento? actual, int? posicion}) async {
    var resultado = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CrearEjercicio_Pagina3(entrenamiento: actual),
      ),
    );

    if (resultado != null && resultado is Entrenamiento) {
      setState(() {
        if (posicion != null) {
          entrenamientos[posicion] = resultado;
          mostrarAviso('Entrenamiento editado');
        } else {
          entrenamientos.add(resultado);
          mostrarAviso('Entrenamiento añadido');
        }
      });
    }
  }

  /// Pide confirmación y borra el entrenamiento de la lista.
  /// @param posicion índice del entrenamiento a eliminar.
  /// @return nada (`void`).
  void borrarEntrenamiento(int posicion) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Borrar entrenamiento'),
          content: Text('¿Seguro que quieres borrar este entrenamiento?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Cancelar'),
            ),
            TextButton(
              onPressed: () {
                HapticFeedback.mediumImpact();
                setState(() {
                  entrenamientos.removeAt(posicion);
                });
                Navigator.pop(context);
                mostrarAviso('Entrenamiento borrado');
              },
              child: Text('Borrar', style: TextStyle(color: colorRojo)),
            ),
          ],
        );
      },
    );
  }

  /// Construye la lista de entrenamientos.
  /// @param context contexto del árbol de widgets.
  /// @return [Scaffold] con la lista y el botón añadir.
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: colorRojo,
        foregroundColor: Colors.white,
        title: Text('MYBASIX FIT'),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: colorRojo,
        foregroundColor: Colors.white,
        onPressed: () => abrirFormulario(),
        child: Icon(Icons.add),
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(12),
        itemCount: entrenamientos.length,
        itemBuilder: (context, index) {
          var item = entrenamientos[index];
          return TarjetaEntrenamiento(
            entrenamiento: item,
            alTocar: () {
              int completados = 0;
              for (var e in entrenamientos) {
                if (e.completado) completados++;
              }
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => Descripcion_Pagina4(
                    entrenamiento: item,
                    total: entrenamientos.length,
                    completados: completados,
                    alEditar: () {
                      Navigator.pop(context);
                      abrirFormulario(actual: item, posicion: index);
                    },
                  ),
                ),
              );
            },
            alCompletar: () {
              setState(() {
                item.completado = !item.completado;
              });
              mostrarAviso(
                item.completado ? 'Completado' : 'Marcado como pendiente',
              );
            },
            alBorrar: () => borrarEntrenamiento(index),
          );
        },
      ),
    );
  }
}

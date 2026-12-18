import 'package:flutter/material.dart';
import '../main.dart';
import '../Widgets/boton_rojo.dart';
import '../Widgets/entrenamiento.dart';

/// Tercera pantalla: formulario para crear o editar un entrenamiento.
class CrearEjercicio_Pagina3 extends StatefulWidget {
  /// Entrenamiento a editar (o null si es uno nuevo).
  final Entrenamiento? entrenamiento;

  /// Crea [CrearEjercicio_Pagina3].
  /// @param key clave opcional del widget.
  /// @param entrenamiento datos iniciales si se edita.
  /// @return widget [CrearEjercicio_Pagina3].
  const CrearEjercicio_Pagina3({super.key, this.entrenamiento});

  /// Crea el estado de [CrearEjercicio_Pagina3].
  /// @return instancia de [_CrearEjercicio_Pagina3State].
  @override
  State<CrearEjercicio_Pagina3> createState() => _CrearEjercicio_Pagina3State();
}

/// Estado de [CrearEjercicio_Pagina3] con los campos del formulario.
class _CrearEjercicio_Pagina3State extends State<CrearEjercicio_Pagina3> {
  /// Controlador para escribir el nombre.
  TextEditingController controladorTitulo = TextEditingController();

  /// Categoría elegida en el desplegable.
  String categoriaElegida = 'Fuerza';

  /// Minutos elegidos en el deslizador.
  double minutosElegidos = 45;

  /// Interruptor de alta intensidad.
  bool altaIntensidad = false;

  /// Opciones de categoría.
  List<String> categorias = ['Fuerza', 'Hipertrofia', 'Cardio', 'Movilidad'];

  /// Inicializa los campos si se está editando un entrenamiento.
  /// @return nada (`void`).
  @override
  void initState() {
    super.initState();
    if (widget.entrenamiento != null) {
      controladorTitulo.text = widget.entrenamiento!.titulo;
      categoriaElegida = widget.entrenamiento!.categoria;
      minutosElegidos = widget.entrenamiento!.minutos.toDouble();
      altaIntensidad = widget.entrenamiento!.altaIntensidad;
    }
  }

  /// Comprueba el nombre y devuelve el entrenamiento a [Entrenamientos_Pagina2].
  /// @return nada (`void`).
  void guardar() {
    if (controladorTitulo.text.trim().isEmpty) return;

    var nuevo = Entrenamiento(
      titulo: controladorTitulo.text.trim(),
      categoria: categoriaElegida,
      minutos: minutosElegidos.round(),
      altaIntensidad: altaIntensidad,
      completado: widget.entrenamiento?.completado ?? false,
    );

    Navigator.pop(context, nuevo);
  }

  /// Construye el formulario.
  /// @param context contexto del árbol de widgets.
  /// @return [Scaffold] con los campos del entrenamiento.
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: colorRojo,
        foregroundColor: Colors.white,
        title: Text(
          widget.entrenamiento != null
              ? 'Editar Entrenamiento'
              : 'Nuevo Entrenamiento',
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: controladorTitulo,
              decoration: InputDecoration(
                labelText: 'Nombre del entrenamiento',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 18),
            DropdownButtonFormField<String>(
              value: categoriaElegida,
              decoration: InputDecoration(
                labelText: 'Tipo de rutina',
                border: OutlineInputBorder(),
              ),
              items: categorias.map((cat) {
                return DropdownMenuItem(value: cat, child: Text(cat));
              }).toList(),
              onChanged: (valor) {
                setState(() {
                  categoriaElegida = valor!;
                });
              },
            ),
            SizedBox(height: 18),
            Text('Duración: ${minutosElegidos.round()} minutos'),
            Slider(
              value: minutosElegidos,
              min: 15,
              max: 120,
              divisions: 21,
              activeColor: colorRojo,
              onChanged: (valor) {
                setState(() {
                  minutosElegidos = valor;
                });
              },
            ),
            SwitchListTile(
              title: Text('Alta intensidad'),
              activeColor: colorRojo,
              value: altaIntensidad,
              onChanged: (valor) {
                setState(() {
                  altaIntensidad = valor;
                });
              },
            ),
            Spacer(),
            BotonRojo(texto: 'Guardar', alPulsar: guardar),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Color de fondo oscuro principal de la app.
Color fondoOscuro = Color(0xFF121417);

/// Color rojo/coral principal de la app.
Color colorRojo = Color(0xFFF25C54);

/// Arranca la aplicación con el tema oscuro y la primera pantalla.
void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: fondoOscuro,
        colorScheme: ColorScheme.dark(primary: colorRojo),
      ),
      home: Pagina1(),
    ),
  );
}

/// Modelo que guarda los datos de un entrenamiento.
class Entrenamiento {
  /// Nombre del entrenamiento.
  String titulo;

  /// Tipo de entrenamiento (fuerza, cardio, etc.).
  String categoria;

  /// Duración en minutos.
  int minutos;

  /// Indica si es de alta intensidad.
  bool altaIntensidad;

  /// Indica si ya está completado.
  bool completado;

  /// Crea un [Entrenamiento] con sus datos.
  Entrenamiento({
    required this.titulo,
    required this.categoria,
    required this.minutos,
    this.altaIntensidad = false,
    this.completado = false,
  });
}

/// Botón rojo reutilizable con vibración suave al pulsar.
class BotonRojo extends StatelessWidget {
  /// Texto que muestra el botón.
  final String texto;

  /// Función que se ejecuta al pulsar el botón.
  final VoidCallback alPulsar;

  /// Crea un [BotonRojo].
  const BotonRojo({super.key, required this.texto, required this.alPulsar});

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
  const TarjetaEntrenamiento({
    super.key,
    required this.entrenamiento,
    required this.alTocar,
    required this.alCompletar,
    required this.alBorrar,
  });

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

/// Primera pantalla: bienvenida a la app.
class Pagina1 extends StatelessWidget {
  /// Crea [Pagina1].
  const Pagina1({super.key});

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
                  MaterialPageRoute(builder: (context) => Pagina2()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

/// Segunda pantalla: lista de entrenamientos.
class Pagina2 extends StatefulWidget {
  /// Crea [Pagina2].
  const Pagina2({super.key});

  @override
  State<Pagina2> createState() => _Pagina2State();
}

/// Estado de [Pagina2] con la lista y las acciones.
class _Pagina2State extends State<Pagina2> {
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
  void mostrarAviso(String texto) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(texto), backgroundColor: colorRojo));
  }

  /// Abre [Pagina3] para crear o editar un entrenamiento y guarda el resultado.
  void abrirFormulario({Entrenamiento? actual, int? posicion}) async {
    var resultado = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => Pagina3(entrenamiento: actual)),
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
                  builder: (context) => Pagina4(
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

/// Tercera pantalla: formulario para crear o editar un entrenamiento.
class Pagina3 extends StatefulWidget {
  /// Entrenamiento a editar (o null si es uno nuevo).
  final Entrenamiento? entrenamiento;

  /// Crea [Pagina3].
  const Pagina3({super.key, this.entrenamiento});

  @override
  State<Pagina3> createState() => _Pagina3State();
}

/// Estado de [Pagina3] con los campos del formulario.
class _Pagina3State extends State<Pagina3> {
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

  /// Comprueba el nombre y devuelve el entrenamiento a [Pagina2].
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

/// Cuarta pantalla: detalle del entrenamiento y resumen.
class Pagina4 extends StatelessWidget {
  /// Entrenamiento seleccionado.
  final Entrenamiento entrenamiento;

  /// Total de entrenamientos en la lista.
  final int total;

  /// Cantidad de entrenamientos completados.
  final int completados;

  /// Acción para abrir el formulario de edición.
  final VoidCallback alEditar;

  /// Crea [Pagina4].
  const Pagina4({
    super.key,
    required this.entrenamiento,
    required this.total,
    required this.completados,
    required this.alEditar,
  });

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

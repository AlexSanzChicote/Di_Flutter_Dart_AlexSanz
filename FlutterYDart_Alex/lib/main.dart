import 'package:flutter/material.dart';

const Color kFondoOscuro = Color(0xFF121417);
const Color kCoral = Color(0xFFF25C54);

void main() => runApp(
  MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: ThemeData.dark().copyWith(
      scaffoldBackgroundColor: kFondoOscuro,
      colorScheme: ColorScheme.dark(primary: kCoral, secondary: kCoral),
    ),
    home: const PantallaInicial(),
  ),
);

class Entrenamiento {
  String titulo;
  bool completado;
  Entrenamiento(this.titulo, {this.completado = false});
}

// 1. PANTALLA INICIAL
class PantallaInicial extends StatelessWidget {
  const PantallaInicial({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(18),
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.fitness_center,
                size: 64,
                color: kFondoOscuro,
              ),
            ),
            const SizedBox(height: 18),
            const Text(
              'MybasixTraining',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Aplicación de entrenamiento adaptada a cualquier nivel y edad.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white70, fontSize: 15),
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: kCoral,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const PantallaEntrenamientos(),
                  ),
                ),
                child: const Text(
                  'Entrar',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// 2. PANTALLA PRINCIPAL
class PantallaEntrenamientos extends StatefulWidget {
  const PantallaEntrenamientos({super.key});

  @override
  State<PantallaEntrenamientos> createState() => _PantallaEntrenamientosState();
}

class _PantallaEntrenamientosState extends State<PantallaEntrenamientos> {
  final List<Entrenamiento> _lista = [
    Entrenamiento('Pecho, Espalda'),
    Entrenamiento('Bíceps, Tríceps, Hombros'),
    Entrenamiento('Abdomen, Cardio'),
  ];

  void _aviso(String mensaje) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(mensaje), backgroundColor: kCoral));
  }

  void _anadir() {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: const Color(0xFF1C1F24),
        title: const Text('Nuevo entrenamiento'),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: const InputDecoration(hintText: 'Ej. Pierna y glúteo'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: kCoral,
              foregroundColor: Colors.white,
            ),
            onPressed: () {
              final texto = controller.text.trim();
              if (texto.isNotEmpty) {
                setState(() => _lista.add(Entrenamiento(texto)));
                Navigator.pop(context);
                _aviso('Añadido: $texto');
              }
            },
            child: const Text('Añadir'),
          ),
        ],
      ),
    );
  }

  void _eliminar(int index) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: const Color(0xFF1C1F24),
        title: const Text('Eliminar'),
        content: Text('¿Eliminar "${_lista[index].titulo}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () {
              final nombre = _lista[index].titulo;
              setState(() => _lista.removeAt(index));
              Navigator.pop(context);
              _aviso('Eliminado: $nombre');
            },
            child: const Text('Aceptar', style: TextStyle(color: kCoral)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: kCoral,
        foregroundColor: Colors.white,
        title: const Text(
          'MYBASIX FIT',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: kCoral,
        foregroundColor: Colors.white,
        onPressed: _anadir,
        child: const Icon(Icons.add),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: _lista.length,
        itemBuilder: (context, index) {
          final item = _lista[index];
          return Card(
            color: item.completado ? const Color(0xFFE5F5EA) : Colors.white,
            margin: const EdgeInsets.only(bottom: 10),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            child: ListTile(
              title: Text(
                item.titulo,
                style: TextStyle(
                  color: kFondoOscuro,
                  fontWeight: FontWeight.w600,
                  decoration: item.completado
                      ? TextDecoration.lineThrough
                      : null,
                ),
              ),
              leading: IconButton(
                icon: Icon(
                  item.completado ? Icons.check_circle : Icons.circle_outlined,
                  color: item.completado
                      ? Colors.green.shade700
                      : Colors.black54,
                ),
                onPressed: () {
                  setState(() => item.completado = !item.completado);
                  _aviso(
                    item.completado
                        ? 'Completado: ${item.titulo}'
                        : 'Pendiente: ${item.titulo}',
                  );
                },
              ),
              trailing: IconButton(
                icon: const Icon(Icons.delete_outline, color: kCoral),
                onPressed: () => _eliminar(index),
              ),
            ),
          );
        },
      ),
    );
  }
}

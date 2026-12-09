import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MYBASIX FIT',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF0A0A0A),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFFF5A2A),
          surface: Color(0xFF1A1A1A),
        ),
      ),
      home: const BienvenidaPage(),
    );
  }
}

/// Modelo sencillo de ejercicio.
class Ejercicio {
  final String musculo;
  final String nombre;
  final String detalle;
  bool hecho;

  Ejercicio({
    required this.musculo,
    required this.nombre,
    required this.detalle,
    this.hecho = false,
  });
}

Widget _cabeceraApp() {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Row(
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: const Color(0xFF1A1A1A),
              borderRadius: BorderRadius.circular(6),
            ),
            child: const Icon(
              Icons.fitness_center,
              color: Color(0xFFFF5A2A),
              size: 18,
            ),
          ),
          const SizedBox(width: 8),
          const Text(
            'MYBASIX ',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          const Text(
            'FIT',
            style: TextStyle(
              color: Color(0xFFFF5A2A),
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ],
      ),
      const CircleAvatar(
        radius: 16,
        backgroundColor: Color(0xFF1A1A1A),
        child: Text(
          'K',
          style: TextStyle(
            color: Color(0xFFFF5A2A),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    ],
  );
}

/// BIENVENIDA
class BienvenidaPage extends StatefulWidget {
  const BienvenidaPage({super.key});

  @override
  State<BienvenidaPage> createState() => _BienvenidaPageState();
}

class _BienvenidaPageState extends State<BienvenidaPage> {
  int _tabActual = 0;
  final TextEditingController _buscarCtrl = TextEditingController();

  void _abrirLista({String filtro = ''}) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ListaEjerciciosPage(filtroInicial: filtro),
      ),
    );
  }

  @override
  void dispose() {
    _buscarCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const naranja = Color(0xFFFF5A2A);
    const tarjeta = Color(0xFF1A1A1A);

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _cabeceraApp(),
              const Divider(color: Colors.white12, height: 24),
              const Text(
                'HOY · TU PROGRESO',
                style: TextStyle(
                  color: naranja,
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'BIENVENIDO,\nKIKE.',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 30,
                  fontWeight: FontWeight.w900,
                  height: 1.05,
                ),
              ),
              const SizedBox(height: 16),

              // Botón grande naranja: Nuevo entrenamiento
              GestureDetector(
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Nuevo entrenamiento iniciado'),
                    ),
                  );
                },
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: naranja,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.fitness_center, color: Colors.white, size: 28),
                      SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'LISTO PARA ENTRENAR',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 10,
                              ),
                            ),
                            Text(
                              'Nuevo entrenamiento',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Icon(Icons.arrow_forward, color: Colors.white),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 22),

              const Text(
                'TUS ÚLTIMOS ENTRENAMIENTOS',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
              ),
              const SizedBox(height: 10),

              Card(
                color: tarjeta,
                child: const ListTile(
                  leading: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'HOY',
                        style: TextStyle(fontSize: 10, color: Colors.white54),
                      ),
                      Icon(Icons.check, color: naranja, size: 16),
                    ],
                  ),
                  title: Text(
                    'Pecho, Espalda',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    '55 min · 18 series',
                    style: TextStyle(color: Colors.white54, fontSize: 12),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Card(
                color: tarjeta,
                child: const ListTile(
                  leading: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'LUN',
                        style: TextStyle(fontSize: 10, color: Colors.white54),
                      ),
                      Icon(Icons.check, color: naranja, size: 16),
                    ],
                  ),
                  title: Text(
                    'Bíceps, Tríceps, Hombro',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    '1 h 10 min · 24 series',
                    style: TextStyle(color: Colors.white54, fontSize: 12),
                  ),
                ),
              ),
              const SizedBox(height: 22),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'EXPLORA EJERCICIOS',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                  ),
                  GestureDetector(
                    onTap: () => _abrirLista(),
                    child: const Text(
                      'VER TODOS',
                      style: TextStyle(
                        color: naranja,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),

              TextField(
                controller: _buscarCtrl,
                onSubmitted: (val) => _abrirLista(filtro: val),
                decoration: InputDecoration(
                  hintText: 'Buscar ejercicio...',
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: tarjeta,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 10),

              Card(
                color: tarjeta,
                child: ListTile(
                  onTap: () => _abrirLista(filtro: 'Press inclinado'),
                  leading: const Icon(
                    Icons.fitness_center,
                    color: Colors.white70,
                  ),
                  title: const Text(
                    'PECHO · FUERZA',
                    style: TextStyle(
                      color: naranja,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle: const Text(
                    'Press inclinado\nBarra / Mancuernas · 80 kg',
                  ),
                  trailing: const Icon(Icons.chevron_right),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _tabActual,
        type: BottomNavigationBarType.fixed,
        backgroundColor: const Color(0xFF0A0A0A),
        selectedItemColor: naranja,
        unselectedItemColor: Colors.white54,
        onTap: (i) {
          setState(() => _tabActual = i);
          if (i == 2) _abrirLista();
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Inicio'),
          BottomNavigationBarItem(icon: Icon(Icons.bolt), label: 'Entrenar'),
          BottomNavigationBarItem(
            icon: Icon(Icons.fitness_center),
            label: 'Ejercicios',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_today),
            label: 'Calendario',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.group), label: 'Conectar'),
        ],
      ),
    );
  }
}

/// PANTALLA 2: LISTA EJERCICIOS
class ListaEjerciciosPage extends StatefulWidget {
  final String filtroInicial;
  const ListaEjerciciosPage({super.key, this.filtroInicial = ''});

  @override
  State<ListaEjerciciosPage> createState() => _ListaEjerciciosPageState();
}

class _ListaEjerciciosPageState extends State<ListaEjerciciosPage> {
  late final TextEditingController _filtroCtrl;
  String _textoFiltro = '';

  final List<Ejercicio> _lista = [
    Ejercicio(
      musculo: 'PECHO · FUERZA',
      nombre: 'Press inclinado',
      detalle: 'Barra / Mancuernas · 80 kg',
    ),
    Ejercicio(
      musculo: 'PIERNA · FUERZA',
      nombre: 'Sentadilla',
      detalle: 'Con barra · 120 kg',
    ),
    Ejercicio(
      musculo: 'ESPALDA · FUERZA',
      nombre: 'Peso muerto',
      detalle: 'Convencional · 140 kg',
    ),
    Ejercicio(
      musculo: 'ESPALDA · CALISTENIA',
      nombre: 'Dominadas',
      detalle: 'Agarre prono · 3x12 reps',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _textoFiltro = widget.filtroInicial;
    _filtroCtrl = TextEditingController(text: widget.filtroInicial);
  }

  @override
  void dispose() {
    _filtroCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const naranja = Color(0xFFFF5A2A);
    const tarjeta = Color(0xFF1A1A1A);

    final visibles = _lista.where((e) {
      final q = _textoFiltro.toLowerCase().trim();
      if (q.isEmpty) return true;
      return e.nombre.toLowerCase().contains(q) ||
          e.musculo.toLowerCase().contains(q);
    }).toList();

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _cabeceraApp(),
              const Divider(color: Colors.white12, height: 24),
              const Text(
                'TU BIBLIOTECA',
                style: TextStyle(
                  color: naranja,
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'ELIGE TU\nEJERCICIO.',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 30,
                  fontWeight: FontWeight.w900,
                  height: 1.05,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Busca un movimiento y empieza a registrar peso, repeticiones y series.',
                style: TextStyle(color: Colors.white54, fontSize: 12),
              ),
              const SizedBox(height: 14),
              TextField(
                controller: _filtroCtrl,
                onChanged: (val) => setState(() => _textoFiltro = val),
                decoration: InputDecoration(
                  hintText: 'Buscar por nombre o músculo...',
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: tarjeta,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '${visibles.length} EJERCICIOS',
                    style: const TextStyle(
                      color: Colors.white54,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Text(
                    'TODOS LOS NIVELES',
                    style: TextStyle(
                      color: Colors.white54,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Expanded(
                child: ListView.builder(
                  itemCount: visibles.length,
                  itemBuilder: (context, index) {
                    final item = visibles[index];
                    return Card(
                      color: tarjeta,
                      margin: const EdgeInsets.only(bottom: 8),
                      child: ListTile(
                        leading: Icon(
                          item.hecho
                              ? Icons.check_circle
                              : Icons.fitness_center,
                          color: item.hecho ? naranja : Colors.white70,
                        ),
                        title: Text(
                          item.musculo,
                          style: const TextStyle(
                            color: naranja,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        subtitle: Text('${item.nombre}\n${item.detalle}'),
                        isThreeLine: true,
                        trailing: IconButton(
                          icon: const Icon(
                            Icons.delete_outline,
                            color: Colors.white54,
                          ),
                          onPressed: () {
                            setState(() => _lista.remove(item));
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Eliminado: ${item.nombre}'),
                              ),
                            );
                          },
                        ),
                        onTap: () {
                          setState(() => item.hecho = !item.hecho);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                '${item.nombre}: ${item.hecho ? "marcado" : "pendiente"}',
                              ),
                            ),
                          );
                        },
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 2,
        type: BottomNavigationBarType.fixed,
        backgroundColor: const Color(0xFF0A0A0A),
        selectedItemColor: naranja,
        unselectedItemColor: Colors.white54,
        onTap: (i) {
          if (i == 0) Navigator.pop(context);
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Inicio'),
          BottomNavigationBarItem(icon: Icon(Icons.bolt), label: 'Entrenar'),
          BottomNavigationBarItem(
            icon: Icon(Icons.fitness_center),
            label: 'Ejercicios',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_today),
            label: 'Calendario',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.group), label: 'Conectar'),
        ],
      ),
    );
  }
}

import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const GeneradorEquiposApp());
}

class GeneradorEquiposApp extends StatelessWidget {
  const GeneradorEquiposApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Generador de Equipos',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.purple,
        scaffoldBackgroundColor: const Color(0xFFF7F7FA),
        useMaterial3: true,
      ),
      home: const GeneradorEquiposScreen(),
    );
  }
}

/// Pantalla principal donde se configuran e ingresan los datos para los equipos.
class GeneradorEquiposScreen extends StatefulWidget {
  const GeneradorEquiposScreen({super.key});

  @override
  State<GeneradorEquiposScreen> createState() => _GeneradorEquiposScreenState();
}

class _GeneradorEquiposScreenState extends State<GeneradorEquiposScreen> {
  // Controladores para los campos de texto
  final TextEditingController _participantesController = TextEditingController();
  final TextEditingController _tituloController = TextEditingController();
  final TextEditingController _cantidadController = TextEditingController(text: '2');

  // Tipo de división: true = por "Cantidad de equipos", false = por "Participantes por equipo"
  bool _dividirPorEquipos = true;

  // Lista para almacenar el resultado generado
  List<Map<String, dynamic>> _resultadoEquipos = [];
  bool _generado = false;

  /// Método que limpia todos los campos y reinicia el estado
  void _limpiarFormulario() {
    setState(() {
      _participantesController.clear();
      _tituloController.clear();
      _cantidadController.text = '2';
      _resultadoEquipos.clear();
      _generado = false;
    });
  }

  /// Lógica principal para procesar la lista y repartir a los participantes aleatoriamente
  void _generarEquipos() {
    // 1. Obtener y limpiar la lista de participantes introducidos (uno por línea)
    final lineas = _participantesController.text
        .split('\n')
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();

    if (lineas.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Por favor, ingresa al menos un participante.')),
      );
      return;
    }

    final int valorModo = int.tryParse(_cantidadController.text) ?? 1;
    if (valorModo <= 0) return;

    // 2. Separar los participantes en Líderes (marcados con *) y Miembros normales
    List<String> lideres = [];
    List<String> normales = [];

    for (var p in lineas) {
      if (p.startsWith('*')) {
        lideres.add(p.substring(1).trim()); // Quitamos el '*'
      } else {
        normales.add(p);
      }
    }

    // Mezclar listas de forma aleatoria
    final random = Random();
    lideres.shuffle(random);
    normales.shuffle(random);

    // 3. Determinar el número total de equipos a crear
    int numEquipos;
    if (_dividirPorEquipos) {
      numEquipos = valorModo;
    } else {
      // Si dividimos por "participantes por equipo"
      numEquipos = (lineas.length / valorModo).ceil();
    }

    if (numEquipos <= 0) numEquipos = 1;

    // Estructura inicial para los equipos
    List<Map<String, dynamic>> equiposTemp = List.generate(
      numEquipos,
      (index) => {
        'nombre': 'Equipo ${index + 1}',
        'lider': null,
        'miembros': <String>[],
      },
    );

    // 4. Asignar Líderes a los equipos
    for (int i = 0; i < lideres.length; i++) {
      int equipoIndex = i % numEquipos;
      if (equiposTemp[equipoIndex]['lider'] == null) {
        equiposTemp[equipoIndex]['lider'] = lideres[i];
      } else {
        // Si ya hay líder en ese equipo, pasa como miembro normal
        (equiposTemp[equipoIndex]['miembros'] as List<String>).add(lideres[i]);
      }
    }

    // 5. Repartir el resto de los participantes equitativamente
    for (int i = 0; i < normales.length; i++) {
      int equipoIndex = i % numEquipos;
      (equiposTemp[equipoIndex]['miembros'] as List<String>).add(normales[i]);
    }

    // Actualizar el estado con el resultado
    setState(() {
      _resultadoEquipos = equiposTemp;
      _generado = true;
    });
  }

  @override
  void dispose() {
    _participantesController.dispose();
    _tituloController.dispose();
    _cantidadController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Generador de Equipos'),
        backgroundColor: Colors.purple.shade700,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Center(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 900),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Encabezado
                const Text(
                  'Generador de Equipos y Grupos Aleatorios',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 5),
                const Text(
                  'Crea equipos al azar a partir de una lista de nombres de forma automática.',
                  style: TextStyle(color: Colors.grey),
                ),
                const SizedBox(height: 20),

                // Tarjeta principal del formulario
                Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  child: Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      children: [
                        LayoutBuilder(
                          builder: (context, constraints) {
                            // Layout responsivo según ancho de pantalla
                            bool esPantallaAncha = constraints.maxWidth > 600;
                              return Flex(
                                direction: esPantallaAncha ? Axis.horizontal : Axis.vertical,
                                crossAxisAlignment: CrossAxisAlignment.start, // <--- Nombre correcto de la propiedad
                                children: [
                                // Seccion 1: Ingreso de participantes
                                Expanded(
                                  flex: esPantallaAncha ? 1 : 0,
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      const Text(
                                        '1. Ingresa los participantes',
                                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                                      ),
                                      const SizedBox(height: 10),
                                      TextField(
                                        controller: _participantesController,
                                        maxLines: 8,
                                        decoration: const InputDecoration(
                                          hintText: 'Cada participante debe estar en una nueva línea',
                                          border: OutlineInputBorder(),
                                        ),
                                      ),
                                      const SizedBox(height: 5),
                                      const Text(
                                        'Agrega un * para indicar líderes de grupo. Ej: *Líder',
                                        style: TextStyle(fontSize: 12, color: Colors.grey),
                                      ),
                                    ],
                                  ),
                                ),
                                if (esPantallaAncha) const SizedBox(width: 24),
                                if (!esPantallaAncha) const SizedBox(height: 20),

                                // Seccion 2 y 3: Opciones y Título
                                Expanded(
                                  flex: esPantallaAncha ? 1 : 0,
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      const Text(
                                        '2. Cómo dividir:',
                                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                                      ),
                                      Row(
                                        children: [
                                          Radio<bool>(
                                            value: true,
                                            groupValue: _dividirPorEquipos,
                                            onChanged: (val) => setState(() => _dividirPorEquipos = val!),
                                          ),
                                          const Text('Cantidad de equipos'),
                                          Radio<bool>(
                                            value: false,
                                            groupValue: _dividirPorEquipos,
                                            onChanged: (val) => setState(() => _dividirPorEquipos = val!),
                                          ),
                                          const Text('Participantes por equipo'),
                                        ],
                                      ),
                                      const SizedBox(height: 5),
                                      TextField(
                                        controller: _cantidadController,
                                        keyboardType: TextInputType.number,
                                        decoration: InputDecoration(
                                          labelText: _dividirPorEquipos
                                              ? 'Número de equipos'
                                              : 'Número de participantes por equipo',
                                          border: const OutlineInputBorder(),
                                        ),
                                      ),
                                      const SizedBox(height: 20),

                                      const Text(
                                        '3. Título (Opcional)',
                                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                                      ),
                                      const SizedBox(height: 10),
                                      TextField(
                                        controller: _tituloController,
                                        decoration: const InputDecoration(
                                          hintText: 'Ej: Copa del Mundo Qatar 2022',
                                          border: OutlineInputBorder(),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                        const SizedBox(height: 20),

                        // Botones de acción
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            TextButton(
                              onPressed: _limpiarFormulario,
                              child: const Text('Limpiar', style: TextStyle(color: Colors.purple)),
                            ),
                            const SizedBox(width: 10),
                            ElevatedButton(
                              onPressed: _generarEquipos,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFFD81B60), // Color magenta/rosado
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                              ),
                              child: const Text('Generar equipos'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                // Muestra de los resultados generados
                if (_generado) ...[
                  if (_tituloController.text.isNotEmpty)
                    Center(
                      child: Text(
                        _tituloController.text,
                        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.purple),
                      ),
                    ),
                  const SizedBox(height: 15),
                  Wrap(
                    spacing: 15,
                    runSpacing: 15,
                    children: _resultadoEquipos.map((eq) {
                      return SizedBox(
                        width: 260,
                        child: Card(
                          color: Colors.white,
                          elevation: 3,
                          child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  eq['nombre'],
                                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.purple),
                                ),
                                const Divider(),
                                if (eq['lider'] != null) ...[
                                  Text(
                                    '⭐ Líder: ${eq['lider']}',
                                    style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.amber),
                                  ),
                                  const SizedBox(height: 5),
                                ],
                                const Text('Miembros:', style: TextStyle(fontWeight: FontWeight.w600)),
                                ...((eq['miembros'] as List<String>).map(
                                  (m) => Padding(
                                    padding: const EdgeInsets.only(left: 8.0, top: 2.0),
                                    child: Text('• $m'),
                                  ),
                                )),
                              ],
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

// 1. PUNTO DE ENTRADA
void main() => runApp(const MaterialApp(home: Calculadora()));

// 2. WIDGET CON ESTADO
class Calculadora extends StatefulWidget {
  const Calculadora({super.key});

  @override
  State<Calculadora> createState() => _CalculadoraState();
}

// 3. CLASE DE ESTADO
class _CalculadoraState extends State<Calculadora> {
  // Controladores para capturar los números
  final n1 = TextEditingController();
  final n2 = TextEditingController();
  
  // Variable donde guardamos el resultado
  String resultado = '';

  // Operación seleccionada por defecto
  String operacionSeleccionada = '+';

  // Lógica para realizar el cálculo dinámico
  void _calcular() {
    setState(() {
      double? num1 = double.tryParse(n1.text);
      double? num2 = double.tryParse(n2.text);

      // Si los campos están vacíos o no son números válidos, no muestra error continuo, solo limpia el resultado
      if (num1 == null || num2 == null) {
        resultado = '';
        return;
      }

      double calc = 0;
      if (operacionSeleccionada == '+') calc = num1 + num2;
      if (operacionSeleccionada == '-') calc = num1 - num2;
      if (operacionSeleccionada == '*') calc = num1 * num2;
      if (operacionSeleccionada == '/') {
        if (num2 == 0) {
          resultado = 'No se puede dividir entre cero';
          return;
        }
        calc = num1 / num2;
      }

      // Formateo para quitar el .0 si es entero exacto
      resultado = (calc % 1 == 0) ? '${calc.toInt()}' : '$calc';
    });
  }

  // Función para reiniciar todos los campos
  void _limpiar() {
    setState(() {
      n1.clear();
      n2.clear();
      resultado = '';
      operacionSeleccionada = '+';
    });
  }

  // Widget auxiliar para crear cada Radio Button con su texto
  Widget _opcionRadio(String titulo, String valor) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Radio<String>(
          value: valor,
          groupValue: operacionSeleccionada,
          onChanged: (nuevoValor) {
            setState(() {
              operacionSeleccionada = nuevoValor!;
            });
            _calcular(); // ⚡ ¡AQUÍ ESTÁ EL TRUCO! Recalcula al cambiar la opción
          },
        ),
        Text(titulo),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // CAJA DE TEXTO 1 (Recalcula automáticamente al escribir)
            TextField(
              controller: n1,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'numero 1:'),
              onChanged: (_) => _calcular(), // ⚡ Recalcula si el usuario cambia el número
            ),
            const SizedBox(height: 10),

            // CAJA DE TEXTO 2 (Recalcula automáticamente al escribir)
            TextField(
              controller: n2,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'numero 2:'),
              onChanged: (_) => _calcular(), // ⚡ Recalcula si el usuario cambia el número
            ),
            const SizedBox(height: 15),

            // SECCIÓN DE RADIO BUTTONS
            const Text(
              'Selecciona una operación:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 5),

            Wrap(
              spacing: 10,
              alignment: WrapAlignment.center,
              children: [
                _opcionRadio('Sumar', '+'),
                _opcionRadio('Restar', '-'),
                _opcionRadio('Multiplicar', '*'),
                _opcionRadio('Dividir', '/'),
              ],
            ),
            const SizedBox(height: 15),

            // SOLO QUEDA EL BOTÓN LIMPIAR
            ElevatedButton(
              onPressed: _limpiar,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
                foregroundColor: Colors.white,
                shape: const StadiumBorder(),
              ),
              child: const Text('Limpiar'),
            ),
            const SizedBox(height: 20),

            // BARRA DE RESULTADO
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(5),
              ),
              child: Text(
                resultado,
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
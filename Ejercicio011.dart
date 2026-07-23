// División entera y módulo

// Enunciado. Hay 33 aprendices y se forman equipos de 5.
// Calcule cuántos equipos completos salen (~/) y cuántos aprendices quedan sin equipo (%).

void main() {
  int aprendices = 33;
  int tamanoEquipo = 5;

  int equiposCompletos = aprendices ~/ tamanoEquipo;
  int aprendicesRestantes = aprendices % tamanoEquipo;

  print('Equipos completos: $equiposCompletos');
  print('Aprendices restantes: $aprendicesRestantes');
}

/**
 * Explicacion. EN dart, / siempre devuelve double (33 / 5 es 6.6).
 * Para division entera existe ~/, y % entrega el residuo. Son la pareja perfecta para repartir, paginar y ciclar
 */
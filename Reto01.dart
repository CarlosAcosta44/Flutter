// ★ Reto integrador · Ficha del aprendiz
//Enunciado. Integre la temática: declare los datos de un aprendiz con los tipos correctos
//(nombre, ficha, promedio, activo) y un teléfono de acudiente que puede ser nulo.
// Imprima una ficha de presentación de cuatro líneas donde el teléfono muestre «No registrado» si es nulo.

void main(){
  String nombre = "Carlos Acosta";
  int ficha = 3278641;
  double promedio = 80;
  final activo = true;
  String? telefonoAcu;


  print('Nombre:  $nombre');
  print('ficha:  $ficha');
  print('promedio:  $promedio');
  print('Activo:  $activo');
  print('Telefono acudiente:  $telefonoAcu');

}
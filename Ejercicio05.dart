// final y const: dos formas de no cambiar

void main(){
  
  const double notaMaxima = 5.0; // no se puede cambiar
  final int codigoSesion = DateTime.now().millisecond; //Valor fijo desde el inicio del programa (t. Ejecucion)
  print ('La nota maxima institucional es : $notaMaxima'); 
  print ('El codigo de sesion se genero en tiempo de ejecucion: $codigoSesion');
  //notaMaxima = 6.0; -> error: no se pude reasignar
  print(codigoSesion >= 0); // Solo comprobamos que existe
  
}
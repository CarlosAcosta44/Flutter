// Variables anulables y el operador ??

void main(){
  String? nombre; // Variable anulable
  //print(nombre ?? 'Sin Nombre registrado');
  nombre = 'Juan';
  print(nombre ?? 'Sin Nombre registrado');

  /**
   * Explicacion. El signo ? despues del tipo declara que la variable admite null.
   * El operador ?? (si es nulo, entonces) entrega un valor por defecto
   */

}
// Inicializacion tardia con late
// Declare una variable late String que se inicializa despues de su declaracion pero antes de ususarce e imprimirla

void main(){
  late String mensaje;

  // ...Otras instruccion o logica del programa...
  
    // Inicializacion de la variable
    mensaje = "¡Hola, SENA CEET!";

    // Uso de la variable
    print(mensaje);
}

/**
 * Explicacion. 'late' le dice al compilador: sera no nula cuando la use, aunque no la asigne aqui mismo. Si la usa antes
 * Es util en atributos que se configuran en un metodo de inicializacion.
 */
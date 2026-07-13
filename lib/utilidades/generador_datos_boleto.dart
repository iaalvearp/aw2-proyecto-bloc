import 'dart:math';

class GeneradorDatosBoleto {
  static final Random _random = Random();

  static String generarAsiento() {
    const letras = ['A', 'B', 'C', 'D', 'E', 'F'];
    return '${1 + _random.nextInt(30)}${letras[_random.nextInt(letras.length)]}';
  }

  static String generarPuerta() {
    const letras = ['A', 'B', 'C', 'D'];
    return '${letras[_random.nextInt(letras.length)]}${1 + _random.nextInt(8)}';
  }
}

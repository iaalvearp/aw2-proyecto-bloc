import 'dart:math';

class GeneradorCodigoReserva {
  static final Random _random = Random();

  static String generarCodigoUnico(Set<String> codigosExistentes) {
    String codigoGenerado;
    do {
      final numero = 1000 + _random.nextInt(9000);
      codigoGenerado = 'ALF-2026-$numero';
    } while (codigosExistentes.contains(codigoGenerado));
    return codigoGenerado;
  }
}

import '../../modelos/datos_reserva_vuelo.dart';
import '../../modelos/datos_vuelo_disponible.dart';

class ReservaVueloEstado {
  const ReservaVueloEstado({
    required this.pasoActual,
    required this.vuelosDisponibles,
    required this.tipoVuelo,
    required this.ciudadOrigen,
    required this.ciudadDestino,
    required this.fechaSalida,
    required this.nombres,
    required this.apellidos,
    required this.tipoDocumento,
    required this.numeroDocumento,
    required this.correoElectronico,
    required this.prefijoTelefonico,
    required this.telefono,
    required this.ruc,
    required this.pinReserva,
    required this.confirmacionPinReserva,
    required this.pinVisible,
    required this.erroresValidacion,
    required this.cargando,
    this.vueloSeleccionado,
    this.reservaConfirmada,
  });

  factory ReservaVueloEstado.inicial(
    List<DatosVueloDisponible> vuelosDisponibles,
  ) {
    return ReservaVueloEstado(
      pasoActual: 0,
      vuelosDisponibles: vuelosDisponibles,
      tipoVuelo: 'Nacional',
      ciudadOrigen: '',
      ciudadDestino: '',
      fechaSalida: '',
      nombres: '',
      apellidos: '',
      tipoDocumento: 'Cedula',
      numeroDocumento: '',
      correoElectronico: '',
      prefijoTelefonico: '+593',
      telefono: '',
      ruc: '',
      pinReserva: '',
      confirmacionPinReserva: '',
      pinVisible: false,
      erroresValidacion: const {},
      cargando: false,
    );
  }

  final int pasoActual;
  final List<DatosVueloDisponible> vuelosDisponibles;
  final String tipoVuelo;
  final String ciudadOrigen;
  final String ciudadDestino;
  final String fechaSalida;
  final DatosVueloDisponible? vueloSeleccionado;
  final String nombres;
  final String apellidos;
  final String tipoDocumento;
  final String numeroDocumento;
  final String correoElectronico;
  final String prefijoTelefonico;
  final String telefono;
  final String ruc;
  final String pinReserva;
  final String confirmacionPinReserva;
  final bool pinVisible;
  final Map<String, String> erroresValidacion;
  final bool cargando;
  final DatosReservaVuelo? reservaConfirmada;

  List<String> get ciudadesOrigen {
    return vuelosDisponibles
        .where((vuelo) => vuelo.tipoVuelo == tipoVuelo)
        .map((vuelo) => vuelo.ciudadOrigen)
        .toSet()
        .toList()
      ..sort();
  }

  List<String> get ciudadesDestino {
    return vuelosDisponibles
        .where(
          (vuelo) =>
              vuelo.tipoVuelo == tipoVuelo &&
              vuelo.ciudadOrigen == ciudadOrigen,
        )
        .map((vuelo) => vuelo.ciudadDestino)
        .toSet()
        .toList()
      ..sort();
  }

  List<DatosVueloDisponible> get vuelosFiltrados {
    return vuelosDisponibles
        .where(
          (vuelo) =>
              vuelo.tipoVuelo == tipoVuelo &&
              vuelo.ciudadOrigen == ciudadOrigen &&
              vuelo.ciudadDestino == ciudadDestino,
        )
        .toList();
  }

  bool get formularioValido => erroresValidacion.isEmpty;

  ReservaVueloEstado copyWith({
    int? pasoActual,
    List<DatosVueloDisponible>? vuelosDisponibles,
    String? tipoVuelo,
    String? ciudadOrigen,
    String? ciudadDestino,
    String? fechaSalida,
    Object? vueloSeleccionado = _sinCambio,
    String? nombres,
    String? apellidos,
    String? tipoDocumento,
    String? numeroDocumento,
    String? correoElectronico,
    String? prefijoTelefonico,
    String? telefono,
    String? ruc,
    String? pinReserva,
    String? confirmacionPinReserva,
    bool? pinVisible,
    Map<String, String>? erroresValidacion,
    bool? cargando,
    Object? reservaConfirmada = _sinCambio,
  }) {
    return ReservaVueloEstado(
      pasoActual: pasoActual ?? this.pasoActual,
      vuelosDisponibles: vuelosDisponibles ?? this.vuelosDisponibles,
      tipoVuelo: tipoVuelo ?? this.tipoVuelo,
      ciudadOrigen: ciudadOrigen ?? this.ciudadOrigen,
      ciudadDestino: ciudadDestino ?? this.ciudadDestino,
      fechaSalida: fechaSalida ?? this.fechaSalida,
      vueloSeleccionado: vueloSeleccionado == _sinCambio
          ? this.vueloSeleccionado
          : vueloSeleccionado as DatosVueloDisponible?,
      nombres: nombres ?? this.nombres,
      apellidos: apellidos ?? this.apellidos,
      tipoDocumento: tipoDocumento ?? this.tipoDocumento,
      numeroDocumento: numeroDocumento ?? this.numeroDocumento,
      correoElectronico: correoElectronico ?? this.correoElectronico,
      prefijoTelefonico: prefijoTelefonico ?? this.prefijoTelefonico,
      telefono: telefono ?? this.telefono,
      ruc: ruc ?? this.ruc,
      pinReserva: pinReserva ?? this.pinReserva,
      confirmacionPinReserva:
          confirmacionPinReserva ?? this.confirmacionPinReserva,
      pinVisible: pinVisible ?? this.pinVisible,
      erroresValidacion: erroresValidacion ?? this.erroresValidacion,
      cargando: cargando ?? this.cargando,
      reservaConfirmada: reservaConfirmada == _sinCambio
          ? this.reservaConfirmada
          : reservaConfirmada as DatosReservaVuelo?,
    );
  }

  static const Object _sinCambio = Object();
}

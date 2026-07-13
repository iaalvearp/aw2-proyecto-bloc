import 'datos_vuelo_disponible.dart';

class DatosReservaVuelo {
  const DatosReservaVuelo({
    required this.codigoReserva,
    required this.tipoVuelo,
    required this.fechaSalida,
    required this.vueloSeleccionado,
    required this.nombres,
    required this.apellidos,
    required this.tipoDocumento,
    required this.numeroDocumento,
    required this.correoElectronico,
    required this.prefijoTelefonico,
    required this.telefono,
    required this.ruc,
    required this.pinReserva,
    required this.asiento,
    required this.puerta,
    required this.estado,
  });

  final String codigoReserva;
  final String tipoVuelo;
  final String fechaSalida;
  final DatosVueloDisponible vueloSeleccionado;
  final String nombres;
  final String apellidos;
  final String tipoDocumento;
  final String numeroDocumento;
  final String correoElectronico;
  final String prefijoTelefonico;
  final String telefono;
  final String ruc;
  final String pinReserva;
  final String asiento;
  final String puerta;
  final String estado;

  String get pasajeroCompleto => '${nombres.trim()} ${apellidos.trim()}'.trim();
  String get ruta =>
      '${vueloSeleccionado.ciudadOrigen} -> ${vueloSeleccionado.ciudadDestino}';

  factory DatosReservaVuelo.fromJson(Map<String, dynamic> json) {
    return DatosReservaVuelo(
      codigoReserva: json['codigoReserva'] as String,
      tipoVuelo: json['tipoVuelo'] as String,
      fechaSalida: json['fechaSalida'] as String,
      vueloSeleccionado: DatosVueloDisponible.fromJson(
        json['vueloSeleccionado'] as Map<String, dynamic>,
      ),
      nombres: json['nombres'] as String,
      apellidos: json['apellidos'] as String,
      tipoDocumento: json['tipoDocumento'] as String,
      numeroDocumento: json['numeroDocumento'] as String,
      correoElectronico: json['correoElectronico'] as String,
      prefijoTelefonico: json['prefijoTelefonico'] as String,
      telefono: json['telefono'] as String,
      ruc: json['ruc'] as String,
      pinReserva: json['pinReserva'] as String? ?? '',
      asiento: json['asiento'] as String,
      puerta: json['puerta'] as String,
      estado: json['estado'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'codigoReserva': codigoReserva,
      'tipoVuelo': tipoVuelo,
      'fechaSalida': fechaSalida,
      'vueloSeleccionado': vueloSeleccionado.toJson(),
      'nombres': nombres,
      'apellidos': apellidos,
      'tipoDocumento': tipoDocumento,
      'numeroDocumento': numeroDocumento,
      'correoElectronico': correoElectronico,
      'prefijoTelefonico': prefijoTelefonico,
      'telefono': telefono,
      'ruc': ruc,
      'pinReserva': pinReserva,
      'asiento': asiento,
      'puerta': puerta,
      'estado': estado,
    };
  }
}

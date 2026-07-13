class DatosVueloDisponible {
  const DatosVueloDisponible({
    required this.codigoVuelo,
    required this.tipoVuelo,
    required this.ciudadOrigen,
    required this.codigoOrigen,
    required this.ciudadDestino,
    required this.codigoDestino,
    required this.horaSalida,
    required this.horaLlegada,
    required this.duracionAproximada,
    required this.valor,
  });

  final String codigoVuelo;
  final String tipoVuelo;
  final String ciudadOrigen;
  final String codigoOrigen;
  final String ciudadDestino;
  final String codigoDestino;
  final String horaSalida;
  final String horaLlegada;
  final String duracionAproximada;
  final double valor;

  factory DatosVueloDisponible.fromJson(Map<String, dynamic> json) {
    return DatosVueloDisponible(
      codigoVuelo: json['codigoVuelo'] as String,
      tipoVuelo: json['tipoVuelo'] as String,
      ciudadOrigen: json['ciudadOrigen'] as String,
      codigoOrigen: json['codigoOrigen'] as String,
      ciudadDestino: json['ciudadDestino'] as String,
      codigoDestino: json['codigoDestino'] as String,
      horaSalida: json['horaSalida'] as String,
      horaLlegada: json['horaLlegada'] as String,
      duracionAproximada: json['duracionAproximada'] as String,
      valor: (json['valor'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'codigoVuelo': codigoVuelo,
      'tipoVuelo': tipoVuelo,
      'ciudadOrigen': ciudadOrigen,
      'codigoOrigen': codigoOrigen,
      'ciudadDestino': ciudadDestino,
      'codigoDestino': codigoDestino,
      'horaSalida': horaSalida,
      'horaLlegada': horaLlegada,
      'duracionAproximada': duracionAproximada,
      'valor': valor,
    };
  }
}
